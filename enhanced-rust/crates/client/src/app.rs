//! The window: input, timing, saving and the surface that wgpu draws to. The same code runs on a computer and in a browser.
use crate::{
    blend::between,
    files::{self, Files},
    fonts,
};
use poptropica_game::{Game, HEIGHT, Input, RATE, save::Save};
use poptropica_movie::{Matrix, Node};
use poptropica_render::Renderer;
use std::sync::Arc;
use web_time::Instant;
use winit::{
    application::ApplicationHandler,
    event::{ElementState, KeyEvent, MouseButton, TouchPhase, WindowEvent},
    event_loop::{ActiveEventLoop, EventLoop, EventLoopProxy},
    keyboard::{KeyCode, PhysicalKey},
    window::{Fullscreen, Window, WindowId},
};

const TITLE: &str = "Poptropica";
/// How wide the view is at least and at most, for its height of 480.
const WIDTHS: [f64; 2] = [560.0, 1710.0];

enum Message {
    Gpu(Box<Opened>),
    File(String, Result<Vec<u8>, String>),
    Failed(String),
}

struct Opened {
    surface: wgpu::Surface<'static>,
    config: wgpu::SurfaceConfiguration,
    device: wgpu::Device,
    queue: wgpu::Queue,
}

struct Gpu {
    surface: wgpu::Surface<'static>,
    config: wgpu::SurfaceConfiguration,
    renderer: Renderer,
}

/// How the view lies in the window.
#[derive(Clone, Copy, Debug, PartialEq)]
struct View {
    width: f64,
    scale: f64,
    left: f64,
    top: f64,
}

impl View {
    /// The whole window, unless that would be too narrow or too wide to play in.
    fn new(w: f64, h: f64) -> View {
        let width = (HEIGHT * w / h).clamp(WIDTHS[0], WIDTHS[1]);
        let scale = (w / width).min(h / HEIGHT);
        View { width, scale, left: (w - width * scale) / 2.0, top: (h - HEIGHT * scale) / 2.0 }
    }

    fn place(&self, [x, y]: [f64; 2]) -> [f64; 2] {
        [(x - self.left) / self.scale, (y - self.top) / self.scale]
    }

    fn matrix(&self) -> Matrix {
        let scale = self.scale as f32;
        Matrix::scale(scale, scale).then(&Matrix::shift(self.left as f32, self.top as f32))
    }
}

struct App {
    files: Files,
    /// Why there is no game, if there is none.
    trouble: Option<String>,
    proxy: EventLoopProxy<Message>,
    window: Option<Arc<Window>>,
    gpu: Option<Gpu>,
    game: Game,
    view: View,
    input: Input,
    /// Left, right, up, down: each has several keys.
    keys: Vec<KeyCode>,
    /// The finger that plays. Fingers leave no pointer behind.
    finger: Option<u64>,
    points: bool,
    last: Instant,
    /// Time since the game's last frame, in seconds.
    late: f64,
    /// The game's last two frames.
    frames: [Vec<Node>; 2],
    shown: bool,
}

/// Runs until the window is closed. In a browser it returns at once and goes on in the background.
pub fn run(files: Result<Files, String>) -> Result<(), String> {
    let event_loop = EventLoop::<Message>::with_user_event().build().map_err(|e| e.to_string())?;
    let save = files::load().map(|s| Save::read(&s)).unwrap_or_default();
    let seed = web_time::SystemTime::now().duration_since(web_time::UNIX_EPOCH).map_or(1, |d| d.as_nanos() as u64);
    let trouble = files.as_ref().err().cloned();
    #[cfg_attr(target_arch = "wasm32", allow(unused_mut))]
    let mut app = App {
        files: files.unwrap_or_default(),
        trouble,
        proxy: event_loop.create_proxy(),
        window: None,
        gpu: None,
        game: Game::new(save, fonts::fallback(), seed),
        view: View::new(1280.0, 720.0),
        input: Input::default(),
        keys: Vec::new(),
        finger: None,
        points: false,
        last: Instant::now(),
        late: 0.0,
        frames: Default::default(),
        shown: false,
    };
    #[cfg(target_arch = "wasm32")]
    {
        use winit::platform::web::EventLoopExtWebSys;
        event_loop.spawn_app(app);
        Ok(())
    }
    #[cfg(not(target_arch = "wasm32"))]
    {
        event_loop.run_app(&mut app).map_err(|e| e.to_string())?;
        app.trouble.map_or(Ok(()), Err)
    }
}

async fn open_gpu(window: Arc<Window>) -> Result<Opened, String> {
    let mut descriptor = wgpu::InstanceDescriptor::new_without_display_handle();
    descriptor.backends = wgpu::Backends::from_env().unwrap_or(wgpu::Backends::all());
    #[cfg(target_arch = "wasm32")]
    let instance = wgpu::util::new_instance_with_webgpu_detection(descriptor).await;
    #[cfg(not(target_arch = "wasm32"))]
    let instance = wgpu::Instance::new(descriptor);
    let size = window.inner_size();
    let surface = instance.create_surface(window).map_err(|e| e.to_string())?;
    let options = wgpu::RequestAdapterOptions { compatible_surface: Some(&surface), ..Default::default() };
    let adapter = instance.request_adapter(&options).await.map_err(|e| e.to_string())?;
    log::info!("{:?}", adapter.get_info());
    let required_limits = wgpu::Limits::downlevel_webgl2_defaults().using_resolution(adapter.limits());
    let descriptor = wgpu::DeviceDescriptor { required_limits, ..Default::default() };
    let (device, queue) = adapter.request_device(&descriptor).await.map_err(|e| e.to_string())?;
    let config = surface.get_default_config(&adapter, size.width.max(1), size.height.max(1));
    let mut config = config.ok_or("the display is not supported")?;
    // Flash mixes colours as they are
    if let Some(f) = surface.get_capabilities(&adapter).formats.iter().find(|f| !f.has_srgb_suffix()) {
        config.format = *f;
    }
    config.present_mode = wgpu::PresentMode::AutoVsync;
    config.desired_maximum_frame_latency = 1;
    surface.configure(&device, &config);
    Ok(Opened { surface, config, device, queue })
}

impl App {
    fn load(&self, name: String) {
        let (files, proxy) = (self.files.clone(), self.proxy.clone());
        #[cfg(target_arch = "wasm32")]
        wasm_bindgen_futures::spawn_local(async move {
            let file = files.fetch(&name).await;
            let _ = proxy.send_event(Message::File(name, file));
        });
        #[cfg(not(target_arch = "wasm32"))]
        std::thread::spawn(move || {
            let file = files.read(&name);
            let _ = proxy.send_event(Message::File(name, file));
        });
    }

    fn fail(&mut self, message: &str) {
        log::error!("{message}");
        self.trouble = Some(message.to_string());
        #[cfg(target_arch = "wasm32")]
        crate::web::fail(message);
        #[cfg(not(target_arch = "wasm32"))]
        if let Some(w) = &self.window {
            w.set_title(&format!("{TITLE} - {message}"));
        }
    }

    /// Lets time pass: the game always moves 31 times a second, whatever the display does.
    fn update(&mut self) {
        let now = Instant::now();
        // after a long break it goes on, instead of catching up
        self.late = (self.late + now.duration_since(self.last).as_secs_f64()).min(4.0 / RATE);
        self.last = now;
        while self.late >= 1.0 / RATE {
            self.late -= 1.0 / RATE;
            self.input.keys = [
                [KeyCode::ArrowLeft, KeyCode::KeyA].as_slice(),
                &[KeyCode::ArrowRight, KeyCode::KeyD],
                &[KeyCode::ArrowUp, KeyCode::KeyW, KeyCode::Space],
                &[KeyCode::ArrowDown, KeyCode::KeyS],
            ]
            .map(|any| self.keys.iter().any(|k| any.contains(k)));
            self.game.resize(self.view.width);
            self.game.input = self.input;
            self.input.pressed = false;
            self.game.tick();
            for name in self.game.files.wanted() {
                self.load(name);
            }
            if std::mem::take(&mut self.game.changed) {
                files::store(&self.game.save.write());
            }
            self.frames.swap(0, 1);
            self.frames[1] = self.game.scene();
        }
    }

    fn draw(&mut self) {
        self.update();
        let Some(gpu) = &mut self.gpu else { return };
        let picture = match gpu.surface.get_current_texture() {
            wgpu::CurrentSurfaceTexture::Success(p) => p,
            wgpu::CurrentSurfaceTexture::Suboptimal(_)
            | wgpu::CurrentSurfaceTexture::Outdated
            | wgpu::CurrentSurfaceTexture::Lost => {
                gpu.surface.configure(gpu.renderer.device(), &gpu.config);
                return;
            }
            _ => return,
        };
        let mut scene = between(&self.frames[0], &self.frames[1], (self.late * RATE) as f32);
        if self.points {
            scene.extend(self.game.pointer(self.input.at));
        }
        let view = self.view.matrix();
        let to = picture.texture.create_view(&Default::default());
        let size = (gpu.config.width, gpu.config.height);
        gpu.renderer.draw(&to, size, &scene, &view, self.game.window().through(&view), self.game.background());
        gpu.renderer.queue().present(picture);
        if !self.shown && self.game.room.is_some() {
            self.shown = true;
            #[cfg(target_arch = "wasm32")]
            crate::web::ready();
        }
    }

    fn press(&mut self, down: bool) {
        self.input.pressed |= down;
        self.input.released |= !down;
        self.input.held = down;
    }

    fn key(&mut self, event: KeyEvent) {
        let PhysicalKey::Code(key) = event.physical_key else { return };
        self.keys.retain(|k| *k != key);
        if event.state == ElementState::Released {
            return;
        }
        self.keys.push(key);
        if event.repeat {
            return;
        }
        match key {
            KeyCode::F11 => {
                if let Some(w) = &self.window {
                    w.set_fullscreen(w.fullscreen().is_none().then_some(Fullscreen::Borderless(None)));
                }
            }
            KeyCode::KeyB | KeyCode::KeyI => self.backpack(),
            KeyCode::Escape | KeyCode::Enter if self.game.is_paused() => self.backpack(),
            _ => {}
        }
    }

    fn backpack(&mut self) {
        let old = self.input;
        self.game.backpack();
        if self.game.input.pressed {
            // the click that closes it is of the next frame
            self.input = Input { pressed: true, ..old };
        }
    }

    fn resize(&mut self, width: u32, height: u32) {
        if let Some(gpu) = &mut self.gpu
            && width > 0
            && height > 0
        {
            let most = gpu.renderer.device().limits().max_texture_dimension_2d;
            (gpu.config.width, gpu.config.height) = (width.min(most), height.min(most));
            gpu.surface.configure(gpu.renderer.device(), &gpu.config);
            self.view = View::new(f64::from(gpu.config.width), f64::from(gpu.config.height));
        }
    }
}

impl ApplicationHandler<Message> for App {
    fn resumed(&mut self, event_loop: &ActiveEventLoop) {
        if self.window.is_some() {
            return;
        }
        let attributes = Window::default_attributes().with_title(TITLE);
        #[cfg(target_arch = "wasm32")]
        let attributes = {
            use winit::platform::web::WindowAttributesExtWebSys;
            attributes.with_canvas(crate::web::canvas())
        };
        #[cfg(not(target_arch = "wasm32"))]
        let attributes = attributes.with_inner_size(winit::dpi::LogicalSize::new(1280.0, 720.0));
        let window = match event_loop.create_window(attributes) {
            Ok(w) => Arc::new(w),
            Err(e) => return self.fail(&e.to_string()),
        };
        self.window = Some(window.clone());
        if let Some(e) = self.trouble.clone() {
            return self.fail(&e);
        }
        // the game draws its own
        window.set_cursor_visible(false);
        let proxy = self.proxy.clone();
        let open = async move {
            let _ = proxy.send_event(match open_gpu(window).await {
                Ok(gpu) => Message::Gpu(Box::new(gpu)),
                Err(e) => Message::Failed(e),
            });
        };
        #[cfg(target_arch = "wasm32")]
        wasm_bindgen_futures::spawn_local(open);
        #[cfg(not(target_arch = "wasm32"))]
        pollster::block_on(open);
    }

    fn user_event(&mut self, _: &ActiveEventLoop, message: Message) {
        match message {
            Message::Gpu(gpu) => {
                let Opened { surface, config, device, queue } = *gpu;
                self.gpu = Some(Gpu { surface, renderer: Renderer::new(device, queue, config.format), config });
                // the window may have changed its size while the graphics card was opened
                if let Some(size) = self.window.as_ref().map(|w| w.inner_size()) {
                    self.resize(size.width, size.height);
                }
                self.last = Instant::now();
                if let Some(w) = &self.window {
                    w.request_redraw();
                }
            }
            Message::File(name, file) => {
                if name == "char.swf"
                    && let Err(e) = &file
                {
                    self.fail(&format!("The original's files can't be read. {e}"));
                }
                self.game.files.supply(&name, file);
            }
            Message::Failed(e) => self.fail(&e),
        }
    }

    fn window_event(&mut self, event_loop: &ActiveEventLoop, _: WindowId, event: WindowEvent) {
        match event {
            WindowEvent::CloseRequested => event_loop.exit(),
            WindowEvent::Resized(size) => self.resize(size.width, size.height),
            WindowEvent::RedrawRequested => {
                self.draw();
                if let Some(w) = &self.window {
                    w.request_redraw();
                }
            }
            WindowEvent::CursorMoved { position, .. } => {
                self.points = true;
                self.input.at = self.view.place([position.x, position.y]);
            }
            WindowEvent::CursorLeft { .. } => self.points = false,
            WindowEvent::MouseInput { state, button: MouseButton::Left, .. } => self.press(state == ElementState::Pressed),
            WindowEvent::Touch(touch) => {
                if *self.finger.get_or_insert(touch.id) != touch.id {
                    return;
                }
                self.points = false;
                self.input.at = self.view.place([touch.location.x, touch.location.y]);
                match touch.phase {
                    TouchPhase::Started => self.press(true),
                    TouchPhase::Moved => {}
                    TouchPhase::Ended | TouchPhase::Cancelled => {
                        self.press(false);
                        self.finger = None;
                    }
                }
            }
            WindowEvent::KeyboardInput { event, .. } => self.key(event),
            // what is let go of elsewhere isn't told here
            WindowEvent::Focused(false) => {
                self.keys.clear();
                self.press(false);
            }
            _ => {}
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_view_fills_wide_windows_and_leaves_bars_in_narrow_ones() {
        let wide = View::new(1920.0, 1080.0);
        assert!((wide.width - 853.33).abs() < 0.01 && wide.left.abs() < 0.01 && wide.top.abs() < 0.01);
        let phone = View::new(400.0, 800.0);
        assert_eq!((phone.width, phone.left), (WIDTHS[0], 0.0));
        assert!(phone.top > 200.0);
        let [x, y] = phone.place([400.0, 400.0]);
        assert!((x - WIDTHS[0]).abs() < 0.01 && (y - HEIGHT / 2.0).abs() < 0.01);
    }
}
