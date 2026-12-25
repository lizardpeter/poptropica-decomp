//! Plays the game without a window and saves pictures of it.
//!
//!     cargo run --release --example play -- <folder of the original> <out folder> <width>x<height> <step>...
//!
//! Steps: `wait:N` frames, `hold:X,Y,N` holds the pointer at a place of the view, `click:X,Y`,
//! `move:X,Y,N` moves the pointer, `key:LRUD,N` holds keys,
//! `go:Room,X,Y`, `item:N`, `event:Name`, `shot:name`, `where` prints the player.
use poptropica::{files::Files, fonts};
use poptropica_game::{Game, Input, room::Way, save::Save};
use poptropica_movie::Matrix;
use poptropica_render::Renderer;

fn main() {
    env_logger::init();
    let args: Vec<String> = std::env::args().skip(1).collect();
    let files = Files(args[0].clone());
    let (w, h) = args[2].split_once('x').expect("a size");
    let (w, h): (u32, u32) = (w.parse().unwrap(), h.parse().unwrap());
    let instance = wgpu::Instance::new(wgpu::InstanceDescriptor::new_without_display_handle());
    let adapter = pollster::block_on(instance.request_adapter(&Default::default())).expect("a graphics card or a stand-in");
    let (device, queue) = pollster::block_on(adapter.request_device(&wgpu::DeviceDescriptor {
        required_limits: wgpu::Limits::downlevel_webgl2_defaults().using_resolution(adapter.limits()),
        ..Default::default()
    }))
    .expect("a device");
    let format = wgpu::TextureFormat::Rgba8Unorm;
    let mut renderer = Renderer::new(device.clone(), queue.clone(), format);
    let target = device.create_texture(&wgpu::TextureDescriptor {
        label: None,
        size: wgpu::Extent3d { width: w, height: h, depth_or_array_layers: 1 },
        mip_level_count: 1,
        sample_count: 1,
        dimension: wgpu::TextureDimension::D2,
        format,
        usage: wgpu::TextureUsages::RENDER_ATTACHMENT | wgpu::TextureUsages::COPY_SRC,
        view_formats: &[],
        texture_binding_view_dimension: None,
    });
    let mut game = Game::new(Save::default(), fonts::fallback(), 7);
    game.resize(480.0 * f64::from(w) / f64::from(h));
    let mut input = Input { at: [320.0, 200.0], ..Input::default() };
    for step in &args[3..] {
        let (what, rest) = step.split_once(':').unwrap_or((step, ""));
        let parts: Vec<&str> = rest.split(',').collect();
        let number = |i: usize| parts.get(i).and_then(|p| p.parse::<f64>().ok()).unwrap_or(0.0);
        let mut frames = 0;
        match what {
            "wait" => frames = number(0) as u32,
            "hold" => {
                input = Input { at: [number(0), number(1)], pressed: true, held: true, ..Input::default() };
                frames = number(2) as u32;
            }
            "move" => {
                input.at = [number(0), number(1)];
                frames = number(2) as u32;
            }
            "click" => {
                input = Input { at: [number(0), number(1)], pressed: true, ..Input::default() };
                frames = 1;
            }
            "key" => {
                input.keys = ['L', 'R', 'U', 'D'].map(|k| parts[0].contains(k));
                frames = number(1) as u32;
            }
            "go" => {
                let at = (parts.len() > 2).then(|| [number(1), number(2)]);
                game.go(Way { room: parts[0].to_string(), at });
                frames = 3;
            }
            "item" => _ = game.save.here().items.insert(number(0) as u32),
            "event" => _ = game.save.here().events.insert(rest.to_string()),
            "where" => {
                let p = game.player().expect("a player");
                let room = game.room.as_ref().map_or("", |r| &r.name);
                println!(
                    "{room} {:?} at {:.1}, {:.1} speed {:.1}, {:.1} items {:?} paused {} goal {:?} {:?}",
                    p.state,
                    p.pose.x,
                    p.pose.y,
                    p.speed,
                    p.v_speed,
                    game.save.islands["Early"].items,
                    game.is_paused(),
                    p.goal,
                    p.target
                );
            }
            "about" => {
                let room = game.room.as_ref().expect("a room");
                println!("{}: {} x {}..{} y {}..{}", room.name, room.title, room.left, room.right, room.up, room.down);
                for h in room.hits.iter().filter(|h| rest == "all" || h.item.is_some()) {
                    println!("  {:?} item {:?} at {:.0}, {:.0} on {}", h.kind, h.item, h.pose.x, h.pose.y, h.on);
                }
                for e in &room.exits {
                    let at = poptropica_game::pose::Pose::from(&game.stage, e.id);
                    println!("  {:?} {:?} at {:.0}, {:.0}", e.label, e.to, at.x, at.y);
                }
            }
            "shot" => {
                let scale = h as f32 / 480.0;
                let view = Matrix::scale(scale, scale);
                let window = game.window().through(&view);
                let mut scene = game.scene();
                scene.extend(game.pointer(input.at));
                renderer.draw(&target.create_view(&Default::default()), (w, h), &scene, &view, window, game.background());
                save(&device, &queue, &target, &format!("{}/{rest}.png", args[1]));
            }
            _ => panic!("no such step: {step}"),
        }
        for _ in 0..frames {
            // everything that is asked for is there in the next frame
            for path in game.files.wanted() {
                let file = files.read(&path);
                game.files.supply(&path, file);
            }
            game.input = input;
            input.pressed = false;
            game.tick();
        }
        (input.held, input.keys) = (false, [false; 4]);
    }
}

fn save(device: &wgpu::Device, queue: &wgpu::Queue, target: &wgpu::Texture, to: &str) {
    let (w, h) = (target.width(), target.height());
    let stride = (w * 4).next_multiple_of(256);
    let buffer = device.create_buffer(&wgpu::BufferDescriptor {
        label: None,
        size: u64::from(stride * h),
        usage: wgpu::BufferUsages::COPY_DST | wgpu::BufferUsages::MAP_READ,
        mapped_at_creation: false,
    });
    let mut encoder = device.create_command_encoder(&Default::default());
    encoder.copy_texture_to_buffer(
        target.as_image_copy(),
        wgpu::TexelCopyBufferInfo {
            buffer: &buffer,
            layout: wgpu::TexelCopyBufferLayout { offset: 0, bytes_per_row: Some(stride), rows_per_image: None },
        },
        target.size(),
    );
    queue.submit([encoder.finish()]);
    buffer.slice(..).map_async(wgpu::MapMode::Read, |r| r.expect("the picture"));
    device.poll(wgpu::PollType::wait_indefinitely()).expect("the picture");
    let data = buffer.slice(..).get_mapped_range().expect("the picture");
    let rows: Vec<u8> = data.chunks(stride as usize).flat_map(|r| &r[..(w * 4) as usize]).copied().collect();
    image::save_buffer(to, &rows, w, h, image::ColorType::Rgba8).expect("a file");
}
