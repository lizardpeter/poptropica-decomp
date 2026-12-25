//! Draws the nodes of a movie with wgpu: Vulkan, DirectX 12 or Metal on a computer, WebGPU or WebGL 2 in a browser.
//!
//! A picture is planned first, as a list of steps, and then recorded in one go. Vector drawings become triangles once for each
//! size they are shown at, so they are sharp in any window. Masks use the stencil: a pixel shows when its stencil value is the
//! number of masks around it. Layers (filters and blend modes) are drawn into textures of their own beforehand.
mod effect;
mod mesh;

use effect::{Effect, Settings};
use mesh::{PICTURE, Vertex};
use poptropica_movie::{Bitmap, BlendMode, Drawing, Matrix, Node, Rect, Tint, bounds};
use std::{
    collections::HashMap,
    hash::{DefaultHasher, Hash, Hasher},
    ops::Range,
    rc::Rc,
    sync::Arc,
};
use wgpu::util::DeviceExt;

const SAMPLES: u32 = 4;
const FORMAT: wgpu::TextureFormat = wgpu::TextureFormat::Rgba8Unorm;
const STENCIL: wgpu::TextureFormat = wgpu::TextureFormat::Depth24PlusStencil8;
/// How many pictures something stays in memory after its last use.
const KEEP: u64 = 600;

#[derive(Clone)]
enum PictureKey {
    None,
    /// The gradients of the drawing itself.
    Ramps,
    Bitmap {
        bitmap: Arc<Bitmap>,
        repeat: bool,
    },
}

impl PartialEq for PictureKey {
    fn eq(&self, other: &Self) -> bool {
        match (self, other) {
            (Self::None, Self::None) | (Self::Ramps, Self::Ramps) => true,
            (Self::Bitmap { bitmap: a, repeat }, Self::Bitmap { bitmap: b, repeat: other }) => a.id == b.id && repeat == other,
            _ => false,
        }
    }
}

#[repr(C)]
#[derive(Clone, Copy, bytemuck::Pod, bytemuck::Zeroable)]
struct Instance {
    matrix: [f32; 6],
    mul: [f32; 4],
    add: [f32; 4],
}

struct Mesh {
    vertices: wgpu::Buffer,
    indices: wgpu::Buffer,
    parts: Vec<(Range<u32>, wgpu::BindGroup)>,
}

/// A texture to draw into and read from.
struct Target {
    size: (u32, u32),
    texture: wgpu::Texture,
    view: wgpu::TextureView,
    bind: wgpu::BindGroup,
}

/// Where drawing happens before it goes to a target with smooth edges.
struct Canvas {
    color: wgpu::TextureView,
    stencil: wgpu::TextureView,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
enum Pipe {
    Over,
    MaskOn,
    MaskOff,
    Add,
    Subtract,
    Multiply,
    Screen,
    Erase,
    Alpha,
    // the rest read what is below
    HardLight,
    Overlay,
    Difference,
    Invert,
    Lighten,
    Darken,
}

impl Pipe {
    fn blend(mode: BlendMode) -> Pipe {
        match mode {
            BlendMode::Normal | BlendMode::Layer => Pipe::Over,
            BlendMode::Multiply => Pipe::Multiply,
            BlendMode::Screen => Pipe::Screen,
            BlendMode::Lighten => Pipe::Lighten,
            BlendMode::Darken => Pipe::Darken,
            BlendMode::Difference => Pipe::Difference,
            BlendMode::Add => Pipe::Add,
            BlendMode::Subtract => Pipe::Subtract,
            BlendMode::Invert => Pipe::Invert,
            BlendMode::Alpha => Pipe::Alpha,
            BlendMode::Erase => Pipe::Erase,
            BlendMode::Overlay => Pipe::Overlay,
            BlendMode::HardLight => Pipe::HardLight,
        }
    }

    fn reads_below(self) -> bool {
        use Pipe::*;
        matches!(self, HardLight | Overlay | Difference | Invert | Lighten | Darken)
    }
}

#[derive(Clone, Copy)]
enum Pass {
    Blur,
    Matrix,
    Edge,
}

enum Step {
    Begin { target: Rc<Target>, first: bool, last: bool, clear: [f64; 4] },
    Draw { pipe: Pipe, stencil: u32, mesh: Rc<Mesh>, part: usize, instances: Range<u32> },
    Layer { pipe: Pipe, stencil: u32, layer: Rc<Target>, below: Option<Rc<Target>>, instance: u32 },
    Copy { from: Rc<Target>, to: Rc<Target> },
    Filter { pass: Pass, from: Rc<Target>, second: Option<Rc<Target>>, to: Rc<Target>, settings: u32 },
}

#[derive(Default)]
struct Plan {
    steps: Vec<Step>,
    instances: Vec<Instance>,
    settings: Vec<u8>,
}

/// The part of the screen that a target shows, in whole pixels.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
struct Region {
    x: i32,
    y: i32,
    w: u32,
    h: u32,
}

impl Region {
    fn rect(&self) -> Rect {
        Rect::new(self.x as f32, self.y as f32, self.w as f32, self.h as f32)
    }

    /// From pixels of the screen to -1..1 across the target.
    fn to_clip(self) -> Matrix {
        let (w, h) = (self.w as f32, self.h as f32);
        Matrix([2.0 / w, 0.0, 0.0, -2.0 / h, -1.0 - 2.0 * self.x as f32 / w, 1.0 + 2.0 * self.y as f32 / h])
    }
}

/// With the number of the last picture that used it.
type Used<T> = (T, u64);

pub struct Renderer {
    device: wgpu::Device,
    queue: wgpu::Queue,
    texture_layout: wgpu::BindGroupLayout,
    settings_layout: wgpu::BindGroupLayout,
    settings_size: u64,
    pipes: HashMap<Pipe, wgpu::RenderPipeline>,
    filters: [wgpu::RenderPipeline; 3],
    /// From the finished picture to the window.
    show: wgpu::RenderPipeline,
    /// For pictures that end at their edge, and for those that repeat.
    samplers: [wgpu::Sampler; 2],
    white: wgpu::BindGroup,
    square: Rc<Mesh>,
    meshes: HashMap<(u64, i32), Used<Rc<Mesh>>>,
    pictures: HashMap<(u64, bool), Used<wgpu::BindGroup>>,
    targets: HashMap<(u32, u32), Vec<Used<Rc<Target>>>>,
    canvases: HashMap<(u32, u32), Used<Canvas>>,
    /// Finished layers from the picture before, by everything that made them.
    layers: HashMap<u64, Used<Rc<Target>>>,
    instances: wgpu::Buffer,
    settings: (wgpu::Buffer, wgpu::BindGroup),
    now: u64,
}

fn texture_entry(binding: u32, ty: wgpu::BindingType) -> wgpu::BindGroupLayoutEntry {
    wgpu::BindGroupLayoutEntry { binding, visibility: wgpu::ShaderStages::FRAGMENT, ty, count: None }
}

fn buffer(device: &wgpu::Device, size: u64, usage: wgpu::BufferUsages) -> wgpu::Buffer {
    let usage = usage | wgpu::BufferUsages::COPY_DST;
    device.create_buffer(&wgpu::BufferDescriptor { label: None, size, usage, mapped_at_creation: false })
}

fn settings_bind(device: &wgpu::Device, layout: &wgpu::BindGroupLayout, buffer: &wgpu::Buffer) -> wgpu::BindGroup {
    let size = wgpu::BufferSize::new(size_of::<Settings>() as u64);
    let resource = wgpu::BindingResource::Buffer(wgpu::BufferBinding { buffer, offset: 0, size });
    device.create_bind_group(&wgpu::BindGroupDescriptor {
        label: Some("settings"),
        layout,
        entries: &[wgpu::BindGroupEntry { binding: 0, resource }],
    })
}

fn blend_state(pipe: Pipe) -> Option<wgpu::BlendState> {
    use wgpu::{BlendComponent, BlendFactor as F, BlendOperation as Op, BlendState};
    let part = |src_factor, dst_factor, operation| BlendComponent { src_factor, dst_factor, operation };
    let over = part(F::One, F::OneMinusSrcAlpha, Op::Add);
    Some(match pipe {
        Pipe::Over | Pipe::MaskOn | Pipe::MaskOff => BlendState { color: over, alpha: over },
        Pipe::Add => BlendState { color: part(F::One, F::One, Op::Add), alpha: over },
        Pipe::Subtract => BlendState { color: part(F::One, F::One, Op::ReverseSubtract), alpha: over },
        Pipe::Multiply => BlendState { color: part(F::Dst, F::OneMinusSrcAlpha, Op::Add), alpha: over },
        Pipe::Screen => BlendState { color: part(F::One, F::OneMinusSrc, Op::Add), alpha: over },
        Pipe::Erase => {
            let c = part(F::Zero, F::OneMinusSrcAlpha, Op::Add);
            BlendState { color: c, alpha: c }
        }
        Pipe::Alpha => {
            let c = part(F::Zero, F::SrcAlpha, Op::Add);
            BlendState { color: c, alpha: c }
        }
        _ => return None,
    })
}

fn make_pipes(device: &wgpu::Device, texture: &wgpu::BindGroupLayout) -> HashMap<Pipe, wgpu::RenderPipeline> {
    let shader = device.create_shader_module(wgpu::include_wgsl!("draw.wgsl"));
    let layout = |groups: &[Option<&wgpu::BindGroupLayout>]| {
        device.create_pipeline_layout(&wgpu::PipelineLayoutDescriptor {
            label: None,
            bind_group_layouts: groups,
            ..Default::default()
        })
    };
    let (one, two) = (layout(&[Some(texture)]), layout(&[Some(texture), Some(texture)]));
    let make = |pipe: Pipe, entry: &str| {
        let pass_op = match pipe {
            Pipe::MaskOn => wgpu::StencilOperation::IncrementClamp,
            Pipe::MaskOff => wgpu::StencilOperation::DecrementClamp,
            _ => wgpu::StencilOperation::Keep,
        };
        let face = wgpu::StencilFaceState { compare: wgpu::CompareFunction::Equal, pass_op, ..Default::default() };
        let masking = matches!(pipe, Pipe::MaskOn | Pipe::MaskOff);
        let attributes = |step_mode, array_stride, attributes| wgpu::VertexBufferLayout { array_stride, step_mode, attributes };
        const VERTEX: [wgpu::VertexAttribute; 4] =
            wgpu::vertex_attr_array![0 => Float32x2, 1 => Float32x2, 2 => Unorm8x4, 3 => Float32x4];
        const INSTANCE: [wgpu::VertexAttribute; 4] =
            wgpu::vertex_attr_array![4 => Float32x4, 5 => Float32x2, 6 => Float32x4, 7 => Float32x4];
        device.create_render_pipeline(&wgpu::RenderPipelineDescriptor {
            label: Some(entry),
            layout: Some(if pipe.reads_below() { &two } else { &one }),
            vertex: wgpu::VertexState {
                module: &shader,
                entry_point: Some("vertex"),
                compilation_options: Default::default(),
                buffers: &[
                    Some(attributes(wgpu::VertexStepMode::Vertex, size_of::<Vertex>() as u64, &VERTEX)),
                    Some(attributes(wgpu::VertexStepMode::Instance, size_of::<Instance>() as u64, &INSTANCE)),
                ],
            },
            fragment: Some(wgpu::FragmentState {
                module: &shader,
                entry_point: Some(entry),
                compilation_options: Default::default(),
                targets: &[Some(wgpu::ColorTargetState {
                    format: FORMAT,
                    blend: blend_state(pipe),
                    write_mask: if masking { wgpu::ColorWrites::empty() } else { wgpu::ColorWrites::ALL },
                })],
            }),
            primitive: wgpu::PrimitiveState::default(),
            depth_stencil: Some(wgpu::DepthStencilState {
                format: STENCIL,
                depth_write_enabled: Some(false),
                depth_compare: Some(wgpu::CompareFunction::Always),
                stencil: wgpu::StencilState { front: face, back: face, read_mask: 0xFF, write_mask: 0xFF },
                bias: Default::default(),
            }),
            multisample: wgpu::MultisampleState { count: SAMPLES, ..Default::default() },
            multiview_mask: None,
            cache: None,
        })
    };
    use Pipe::*;
    let plain = [Over, MaskOn, MaskOff, Add, Subtract, Multiply, Screen, Erase, Alpha].map(|p| (p, make(p, "fragment")));
    let reading = [
        (HardLight, "hard_light"),
        (Overlay, "overlay"),
        (Difference, "difference"),
        (Invert, "invert"),
        (Lighten, "lighten"),
        (Darken, "darken"),
    ];
    plain.into_iter().chain(reading.map(|(p, entry)| (p, make(p, entry)))).collect()
}

impl Renderer {
    /// `format` is the one of the window or texture to draw to, without sRGB conversion: Flash mixes colours as they are.
    pub fn new(device: wgpu::Device, queue: wgpu::Queue, format: wgpu::TextureFormat) -> Renderer {
        let texture_layout = device.create_bind_group_layout(&wgpu::BindGroupLayoutDescriptor {
            label: Some("texture"),
            entries: &[
                texture_entry(
                    0,
                    wgpu::BindingType::Texture {
                        sample_type: wgpu::TextureSampleType::Float { filterable: true },
                        view_dimension: wgpu::TextureViewDimension::D2,
                        multisampled: false,
                    },
                ),
                texture_entry(1, wgpu::BindingType::Sampler(wgpu::SamplerBindingType::Filtering)),
            ],
        });
        let settings_layout = device.create_bind_group_layout(&wgpu::BindGroupLayoutDescriptor {
            label: Some("settings"),
            entries: &[texture_entry(
                0,
                wgpu::BindingType::Buffer {
                    ty: wgpu::BufferBindingType::Uniform,
                    has_dynamic_offset: true,
                    min_binding_size: wgpu::BufferSize::new(size_of::<Settings>() as u64),
                },
            )],
        });
        let shader = device.create_shader_module(wgpu::include_wgsl!("filter.wgsl"));
        let screen_pipe = |entry: &str, format, groups: &[Option<&wgpu::BindGroupLayout>]| {
            let layout = device.create_pipeline_layout(&wgpu::PipelineLayoutDescriptor {
                label: None,
                bind_group_layouts: groups,
                ..Default::default()
            });
            device.create_render_pipeline(&wgpu::RenderPipelineDescriptor {
                label: Some(entry),
                layout: Some(&layout),
                vertex: wgpu::VertexState {
                    module: &shader,
                    entry_point: Some("vertex"),
                    compilation_options: Default::default(),
                    buffers: &[],
                },
                fragment: Some(wgpu::FragmentState {
                    module: &shader,
                    entry_point: Some(entry),
                    compilation_options: Default::default(),
                    targets: &[Some(wgpu::ColorTargetState { format, blend: None, write_mask: wgpu::ColorWrites::ALL })],
                }),
                primitive: wgpu::PrimitiveState::default(),
                depth_stencil: None,
                multisample: wgpu::MultisampleState::default(),
                multiview_mask: None,
                cache: None,
            })
        };
        let (texture, set) = (Some(&texture_layout), Some(&settings_layout));
        let filters = [
            screen_pipe("blur", FORMAT, &[texture, set]),
            screen_pipe("matrix", FORMAT, &[texture, set]),
            screen_pipe("edge", FORMAT, &[texture, set, texture]),
        ];
        let show = screen_pipe("copy", format, &[texture]);
        let sampler = |repeat| {
            let address = if repeat { wgpu::AddressMode::Repeat } else { wgpu::AddressMode::ClampToEdge };
            device.create_sampler(&wgpu::SamplerDescriptor {
                address_mode_u: address,
                address_mode_v: address,
                mag_filter: wgpu::FilterMode::Linear,
                min_filter: wgpu::FilterMode::Linear,
                mipmap_filter: wgpu::MipmapFilterMode::Linear,
                ..Default::default()
            })
        };
        let samplers = [false, true].map(sampler);
        let white = picture(&device, &queue, &texture_layout, &samplers[0], (1, 1), &[255; 4], false);
        let corner = |x: f32, y: f32| Vertex { pos: [x, y], uv: [x, y], color: [255; 4], info: [PICTURE, 0.0, 0.0, 0.0] };
        let corners = [corner(0.0, 0.0), corner(1.0, 0.0), corner(1.0, 1.0), corner(0.0, 1.0)];
        let square = Rc::new(Mesh {
            vertices: filled(&device, wgpu::BufferUsages::VERTEX, bytemuck::cast_slice(&corners)),
            indices: filled(&device, wgpu::BufferUsages::INDEX, bytemuck::cast_slice(&[0u32, 1, 2, 0, 2, 3])),
            parts: Vec::new(),
        });
        let settings = buffer(&device, 1024, wgpu::BufferUsages::UNIFORM);
        let bind = settings_bind(&device, &settings_layout, &settings);
        let align = u64::from(device.limits().min_uniform_buffer_offset_alignment);
        Renderer {
            pipes: make_pipes(&device, &texture_layout),
            filters,
            show,
            samplers,
            white,
            square,
            meshes: HashMap::new(),
            pictures: HashMap::new(),
            targets: HashMap::new(),
            canvases: HashMap::new(),
            layers: HashMap::new(),
            instances: buffer(&device, 1024, wgpu::BufferUsages::VERTEX),
            settings: (settings, bind),
            settings_size: (size_of::<Settings>() as u64).next_multiple_of(align),
            now: 0,
            texture_layout,
            settings_layout,
            device,
            queue,
        }
    }

    pub fn device(&self) -> &wgpu::Device {
        &self.device
    }

    pub fn queue(&self) -> &wgpu::Queue {
        &self.queue
    }

    /// Draws `scene` over `background`. `view` takes the movie's pixels to those of `to`, which is `size` large; nothing shows
    /// outside of `inside`, in pixels of `to`.
    pub fn draw(
        &mut self,
        to: &wgpu::TextureView,
        size: (u32, u32),
        scene: &[Node],
        view: &Matrix,
        inside: Rect,
        background: [u8; 4],
    ) {
        self.now += 1;
        let whole = Region { x: 0, y: 0, w: size.0, h: size.1 }.rect().intersect(&inside);
        let [x, y] = [whole.min[0].round(), whole.min[1].round()];
        let [right, bottom] = [whole.max[0].round(), whole.max[1].round()];
        let mut encoder = self.device.create_command_encoder(&Default::default());
        let mut plan = Plan::default();
        let picture = (right > x && bottom > y).then(|| {
            let region = Region { x: x as i32, y: y as i32, w: (right - x) as u32, h: (bottom - y) as u32 };
            let picture = self.target((region.w, region.h));
            self.plan(scene, view, region, &picture, background.map(|v| f64::from(v) / 255.0), &mut plan);
            self.record(&mut encoder, &plan);
            picture
        });
        {
            let mut pass = begin(&mut encoder, to, Some(wgpu::Color::BLACK));
            if let Some(p) = &picture {
                pass.set_viewport(x, y, p.size.0 as f32, p.size.1 as f32, 0.0, 1.0);
                pass.set_pipeline(&self.show);
                pass.set_bind_group(0, &p.bind, &[]);
                pass.draw(0..3, 0..1);
            }
        }
        self.queue.submit([encoder.finish()]);
        drop((plan, picture));
        self.forget();
    }

    fn forget(&mut self) {
        let now = self.now;
        self.layers.retain(|_, (_, used)| *used == now);
        self.meshes.retain(|_, (_, used)| *used + KEEP > now);
        self.pictures.retain(|_, (_, used)| *used + KEEP > now);
        self.canvases.retain(|_, (_, used)| *used + 60 > now);
        self.targets.retain(|_, list| {
            list.retain(|(_, used)| *used + 60 > now);
            !list.is_empty()
        });
    }

    /// Plans drawing `nodes` into `target`, which shows `region` of the screen.
    fn plan(&mut self, nodes: &[Node], view: &Matrix, region: Region, target: &Rc<Target>, clear: [f64; 4], plan: &mut Plan) {
        let mut layers = Vec::new();
        self.plan_layers(nodes, view, region.rect(), &mut layers, plan);
        let begin = plan.steps.len();
        plan.steps.push(Step::Begin { target: target.clone(), first: true, last: true, clear });
        let mut painter = Painter { renderer: self, view, region, target, clear, plan, layers: layers.into_iter(), begin };
        painter.nodes(nodes, region.rect(), 0);
    }

    /// Draws the layers among `nodes` into textures of their own, in order. None for one that can't be seen.
    fn plan_layers(
        &mut self,
        nodes: &[Node],
        view: &Matrix,
        seen: Rect,
        out: &mut Vec<Option<(Rc<Target>, Region)>>,
        plan: &mut Plan,
    ) {
        for node in nodes {
            match node {
                Node::Draw { .. } => {}
                Node::Mask { mask, content } => {
                    let seen = seen.intersect(&bounds(mask).through(view));
                    self.plan_layers(content, view, seen, out, plan);
                }
                Node::Layer { content, filters, .. } => {
                    let scale = view.size();
                    let reach = if filters.is_empty() { 1.0 } else { effect::reach(filters, scale) };
                    let place = bounds(content).through(view).grow(reach, reach).intersect(&seen.grow(reach, reach));
                    if place.is_empty() || seen.is_empty() {
                        out.push(None);
                        continue;
                    }
                    let most = self.device.limits().max_texture_dimension_2d;
                    let side = |from: f32, to: f32| ((to.ceil() - from.floor()) as u32).next_multiple_of(32).min(most);
                    let region = Region {
                        x: place.min[0].floor() as i32,
                        y: place.min[1].floor() as i32,
                        w: side(place.min[0], place.max[0]),
                        h: side(place.min[1], place.max[1]),
                    };
                    let effects = effect::effects(filters, scale, (region.w, region.h));
                    let key = layer_key(content, &effects, view, region);
                    if let Some((done, used)) = self.layers.get_mut(&key) {
                        *used = self.now;
                        out.push(Some((done.clone(), region)));
                        continue;
                    }
                    let target = self.target((region.w, region.h));
                    self.plan(content, view, region, &target, [0.0; 4], plan);
                    let done = self.plan_effects(&effects, target, plan);
                    self.layers.insert(key, (done.clone(), self.now));
                    out.push(Some((done, region)));
                }
            }
        }
    }

    fn plan_effects(&mut self, effects: &[Effect], mut at: Rc<Target>, plan: &mut Plan) -> Rc<Target> {
        for effect in effects {
            at = match effect {
                Effect::Blur(passes) => self.plan_blur(passes, at, plan),
                Effect::Matrix(settings) => self.plan_filter(Pass::Matrix, settings, &at, None, plan),
                Effect::Edge { blur, edge } => {
                    let blurred = self.plan_blur(blur, at.clone(), plan);
                    self.plan_filter(Pass::Edge, edge, &at, Some(blurred), plan)
                }
            };
        }
        at
    }

    fn plan_blur(&mut self, passes: &[Settings], mut at: Rc<Target>, plan: &mut Plan) -> Rc<Target> {
        for pass in passes {
            at = self.plan_filter(Pass::Blur, pass, &at, None, plan);
        }
        at
    }

    fn plan_filter(
        &mut self,
        pass: Pass,
        settings: &Settings,
        from: &Rc<Target>,
        second: Option<Rc<Target>>,
        plan: &mut Plan,
    ) -> Rc<Target> {
        let to = self.target(from.size);
        let at = plan.settings.len();
        plan.settings.extend(bytemuck::bytes_of(settings));
        plan.settings.resize(at + self.settings_size as usize, 0);
        plan.steps.push(Step::Filter { pass, from: from.clone(), second, to: to.clone(), settings: at as u32 });
        to
    }

    /// A target that nothing uses at the moment.
    fn target(&mut self, size: (u32, u32)) -> Rc<Target> {
        let list = self.targets.entry(size).or_default();
        if let Some((target, used)) = list.iter_mut().find(|(t, _)| Rc::strong_count(t) == 1) {
            *used = self.now;
            return target.clone();
        }
        use wgpu::TextureUsages as Use;
        let usage = Use::RENDER_ATTACHMENT | Use::TEXTURE_BINDING | Use::COPY_SRC | Use::COPY_DST;
        let texture = self.device.create_texture(&texture(size, FORMAT, 1, 1, usage));
        let view = texture.create_view(&Default::default());
        let bind = texture_bind(&self.device, &self.texture_layout, &view, &self.samplers[0]);
        let target = Rc::new(Target { size, texture, view, bind });
        list.push((target.clone(), self.now));
        target
    }

    fn mesh(&mut self, drawing: &Drawing, scale: f32) -> Rc<Mesh> {
        // Made again for every half more size, which keeps curves smooth and lines as thin as they should be.
        let level = (scale.clamp(1e-3, 1e3).log2() * 2.0).round() as i32;
        if let Some((mesh, used)) = self.meshes.get_mut(&(drawing.id, level)) {
            *used = self.now;
            return mesh.clone();
        }
        let made = mesh::triangles(drawing, (level as f32 / 2.0).exp2());
        let ramps = (!made.ramps.is_empty()).then(|| {
            let size = (256, made.ramps.len() as u32 / 1024);
            picture(&self.device, &self.queue, &self.texture_layout, &self.samplers[0], size, &made.ramps, false)
        });
        let parts = made
            .parts
            .into_iter()
            .map(|part| {
                let bind = match part.picture {
                    PictureKey::None => self.white.clone(),
                    PictureKey::Ramps => ramps.clone().unwrap_or_else(|| self.white.clone()),
                    PictureKey::Bitmap { bitmap, repeat } => self.bitmap(&bitmap, repeat),
                };
                (part.indices, bind)
            })
            .collect();
        let mesh = Rc::new(Mesh {
            vertices: filled(&self.device, wgpu::BufferUsages::VERTEX, bytemuck::cast_slice(&made.vertices)),
            indices: filled(&self.device, wgpu::BufferUsages::INDEX, bytemuck::cast_slice(&made.indices)),
            parts,
        });
        self.meshes.insert((drawing.id, level), (mesh.clone(), self.now));
        mesh
    }

    fn bitmap(&mut self, bitmap: &Bitmap, repeat: bool) -> wgpu::BindGroup {
        if let Some((bind, used)) = self.pictures.get_mut(&(bitmap.id, repeat)) {
            *used = self.now;
            return bind.clone();
        }
        let p = bitmap.pixels();
        let sampler = &self.samplers[usize::from(repeat)];
        let bind = picture(&self.device, &self.queue, &self.texture_layout, sampler, (p.width, p.height), &p.rgba, true);
        self.pictures.insert((bitmap.id, repeat), (bind.clone(), self.now));
        bind
    }

    fn canvas(&mut self, size: (u32, u32)) {
        let now = self.now;
        let made = self.canvases.entry(size).or_insert_with(|| {
            let make = |format| {
                let texture = texture(size, format, SAMPLES, 1, wgpu::TextureUsages::RENDER_ATTACHMENT);
                self.device.create_texture(&texture).create_view(&Default::default())
            };
            (Canvas { color: make(FORMAT), stencil: make(STENCIL) }, now)
        });
        made.1 = now;
    }

    fn record(&mut self, encoder: &mut wgpu::CommandEncoder, plan: &Plan) {
        let instances: &[u8] = bytemuck::cast_slice(&plan.instances);
        if (self.instances.size() as usize) < instances.len() {
            self.instances = buffer(&self.device, instances.len().next_power_of_two() as u64, wgpu::BufferUsages::VERTEX);
        }
        self.queue.write_buffer(&self.instances, 0, instances);
        if (self.settings.0.size() as usize) < plan.settings.len() {
            let size = plan.settings.len().next_power_of_two() as u64;
            let settings = buffer(&self.device, size, wgpu::BufferUsages::UNIFORM);
            let bind = settings_bind(&self.device, &self.settings_layout, &settings);
            self.settings = (settings, bind);
        }
        self.queue.write_buffer(&self.settings.0, 0, &plan.settings);
        for step in &plan.steps {
            if let Step::Begin { target, .. } = step {
                self.canvas(target.size);
            }
        }

        let mut steps = plan.steps.iter().peekable();
        while let Some(step) = steps.next() {
            match step {
                Step::Begin { target, first, last, clear } => {
                    let canvas = &self.canvases[&target.size].0;
                    let [r, g, b, a] = *clear;
                    let store = if *last { wgpu::StoreOp::Discard } else { wgpu::StoreOp::Store };
                    let color = wgpu::Color { r, g, b, a };
                    let mut pass = encoder.begin_render_pass(&wgpu::RenderPassDescriptor {
                        label: Some("draw"),
                        color_attachments: &[Some(wgpu::RenderPassColorAttachment {
                            view: &canvas.color,
                            depth_slice: None,
                            resolve_target: Some(&target.view),
                            ops: wgpu::Operations {
                                load: if *first { wgpu::LoadOp::Clear(color) } else { wgpu::LoadOp::Load },
                                store,
                            },
                        })],
                        depth_stencil_attachment: Some(wgpu::RenderPassDepthStencilAttachment {
                            view: &canvas.stencil,
                            depth_ops: Some(wgpu::Operations { load: wgpu::LoadOp::Clear(1.0), store: wgpu::StoreOp::Discard }),
                            stencil_ops: Some(wgpu::Operations {
                                load: if *first { wgpu::LoadOp::Clear(0) } else { wgpu::LoadOp::Load },
                                store,
                            }),
                        }),
                        ..Default::default()
                    });
                    pass.set_vertex_buffer(1, self.instances.slice(..));
                    let (mut pipe_now, mut stencil_now, mut mesh_now) = (None, None, std::ptr::null());
                    while let Some(step) = steps.next_if(|s| matches!(s, Step::Draw { .. } | Step::Layer { .. })) {
                        let (pipe, stencil, mesh) = match step {
                            Step::Draw { pipe, stencil, mesh, .. } => (*pipe, *stencil, mesh),
                            Step::Layer { pipe, stencil, .. } => (*pipe, *stencil, &self.square),
                            _ => continue,
                        };
                        if pipe_now != Some(pipe) {
                            pass.set_pipeline(&self.pipes[&pipe]);
                            pipe_now = Some(pipe);
                        }
                        if stencil_now != Some(stencil) {
                            pass.set_stencil_reference(stencil);
                            stencil_now = Some(stencil);
                        }
                        if mesh_now != Rc::as_ptr(mesh) {
                            pass.set_vertex_buffer(0, mesh.vertices.slice(..));
                            pass.set_index_buffer(mesh.indices.slice(..), wgpu::IndexFormat::Uint32);
                            mesh_now = Rc::as_ptr(mesh);
                        }
                        match step {
                            Step::Draw { mesh, part, instances, .. } => {
                                let (indices, bind) = &mesh.parts[*part];
                                pass.set_bind_group(0, bind, &[]);
                                pass.draw_indexed(indices.clone(), 0, instances.clone());
                            }
                            Step::Layer { layer, below, instance, .. } => {
                                pass.set_bind_group(0, &layer.bind, &[]);
                                if let Some(below) = below {
                                    pass.set_bind_group(1, &below.bind, &[]);
                                }
                                pass.draw_indexed(0..6, 0, *instance..*instance + 1);
                            }
                            _ => {}
                        }
                    }
                }
                Step::Copy { from, to } => {
                    encoder.copy_texture_to_texture(
                        from.texture.as_image_copy(),
                        to.texture.as_image_copy(),
                        from.texture.size(),
                    );
                }
                Step::Filter { pass, from, second, to, settings } => {
                    let mut p = begin(encoder, &to.view, Some(wgpu::Color::TRANSPARENT));
                    p.set_pipeline(&self.filters[*pass as usize]);
                    p.set_bind_group(0, &from.bind, &[]);
                    p.set_bind_group(1, &self.settings.1, &[*settings]);
                    if let Some(second) = second {
                        p.set_bind_group(2, &second.bind, &[]);
                    }
                    p.draw(0..3, 0..1);
                }
                Step::Draw { .. } | Step::Layer { .. } => {}
            }
        }
    }
}

/// Plans the drawing of one target.
struct Painter<'a> {
    renderer: &'a mut Renderer,
    view: &'a Matrix,
    region: Region,
    target: &'a Rc<Target>,
    clear: [f64; 4],
    plan: &'a mut Plan,
    layers: std::vec::IntoIter<Option<(Rc<Target>, Region)>>,
    /// The step that began this target, or took it up again.
    begin: usize,
}

impl Painter<'_> {
    fn nodes(&mut self, nodes: &[Node], seen: Rect, stencil: u32) {
        for node in nodes {
            match node {
                Node::Draw { drawing, matrix, tint } => self.draw(Pipe::Over, drawing, matrix, tint, seen, stencil),
                Node::Mask { mask, content } => {
                    let inside = seen.intersect(&bounds(mask).through(self.view));
                    self.mask(Pipe::MaskOn, mask, inside, stencil);
                    self.nodes(content, inside, stencil + 1);
                    self.mask(Pipe::MaskOff, mask, inside, stencil + 1);
                }
                Node::Layer { tint, blend, .. } => {
                    if let Some(Some((layer, place))) = self.layers.next() {
                        self.layer(layer, place, tint, Pipe::blend(*blend), stencil);
                    }
                }
            }
        }
    }

    /// Only the outline of a mask counts, so everything in it is drawn alike.
    fn mask(&mut self, pipe: Pipe, nodes: &[Node], seen: Rect, stencil: u32) {
        for node in nodes {
            match node {
                Node::Draw { drawing, matrix, .. } => self.draw(pipe, drawing, matrix, &Tint::NONE, seen, stencil),
                Node::Mask { content, .. } | Node::Layer { content, .. } => self.mask(pipe, content, seen, stencil),
            }
        }
    }

    fn instance(&mut self, matrix: &Matrix, tint: &Tint) -> u32 {
        let matrix = matrix.then(&self.region.to_clip());
        self.plan.instances.push(Instance { matrix: matrix.0, mul: tint.mul, add: tint.add });
        self.plan.instances.len() as u32 - 1
    }

    fn draw(&mut self, pipe: Pipe, drawing: &Drawing, matrix: &Matrix, tint: &Tint, seen: Rect, stencil: u32) {
        let matrix = matrix.then(self.view);
        // A straight line has no width in its box.
        if seen.is_empty() || drawing.bounds.through(&matrix).grow(1.0, 1.0).intersect(&seen).is_empty() {
            return;
        }
        let mesh = self.renderer.mesh(drawing, matrix.stretch());
        let at = self.instance(&matrix, tint);
        if mesh.parts.len() == 1
            && let Some(Step::Draw { pipe: p, stencil: s, mesh: m, instances, .. }) = self.plan.steps.last_mut()
            && (*p, *s, instances.end) == (pipe, stencil, at)
            && Rc::ptr_eq(m, &mesh)
        {
            instances.end += 1;
            return;
        }
        for part in 0..mesh.parts.len() {
            self.plan.steps.push(Step::Draw { pipe, stencil, mesh: mesh.clone(), part, instances: at..at + 1 });
        }
    }

    fn layer(&mut self, layer: Rc<Target>, place: Region, tint: &Tint, pipe: Pipe, stencil: u32) {
        let below = pipe.reads_below().then(|| {
            // Stop here, look at what there is so far, and go on.
            if let Step::Begin { last, .. } = &mut self.plan.steps[self.begin] {
                *last = false;
            }
            let below = self.renderer.target(self.target.size);
            self.plan.steps.push(Step::Copy { from: self.target.clone(), to: below.clone() });
            self.begin = self.plan.steps.len();
            let (target, clear) = (self.target.clone(), self.clear);
            self.plan.steps.push(Step::Begin { target, first: false, last: true, clear });
            below
        });
        let matrix = Matrix([place.w as f32, 0.0, 0.0, place.h as f32, place.x as f32, place.y as f32]);
        let instance = self.instance(&matrix, tint);
        self.plan.steps.push(Step::Layer { pipe, stencil, layer, below, instance });
    }
}

fn layer_key(content: &[Node], effects: &[Effect], view: &Matrix, region: Region) -> u64 {
    fn floats(f: &[f32], h: &mut DefaultHasher) {
        h.write(bytemuck::cast_slice(f));
    }
    fn tint_key(t: &Tint, h: &mut DefaultHasher) {
        floats(&t.mul, h);
        floats(&t.add, h);
    }
    fn nodes(list: &[Node], h: &mut DefaultHasher) {
        list.len().hash(h);
        for node in list {
            match node {
                Node::Draw { drawing, matrix, tint } => {
                    drawing.id.hash(h);
                    floats(&matrix.0, h);
                    tint_key(tint, h);
                }
                Node::Mask { mask, content } => {
                    nodes(mask, h);
                    nodes(content, h);
                }
                Node::Layer { content, filters, tint, blend } => {
                    nodes(content, h);
                    // rare enough to write out
                    format!("{filters:?}{blend:?}").hash(h);
                    tint_key(tint, h);
                }
            }
        }
    }
    let mut h = DefaultHasher::new();
    region.hash(&mut h);
    floats(&view.0, &mut h);
    nodes(content, &mut h);
    for e in effects {
        match e {
            Effect::Blur(passes) => h.write(bytemuck::cast_slice(passes)),
            Effect::Matrix(s) => h.write(bytemuck::bytes_of(s)),
            Effect::Edge { blur, edge } => {
                h.write(bytemuck::cast_slice(blur));
                h.write(bytemuck::bytes_of(edge));
            }
        }
    }
    h.finish()
}

fn filled(device: &wgpu::Device, usage: wgpu::BufferUsages, contents: &[u8]) -> wgpu::Buffer {
    device.create_buffer_init(&wgpu::util::BufferInitDescriptor { label: None, contents, usage })
}

fn begin<'a>(
    encoder: &'a mut wgpu::CommandEncoder,
    view: &wgpu::TextureView,
    clear: Option<wgpu::Color>,
) -> wgpu::RenderPass<'a> {
    encoder.begin_render_pass(&wgpu::RenderPassDescriptor {
        color_attachments: &[Some(wgpu::RenderPassColorAttachment {
            view,
            depth_slice: None,
            resolve_target: None,
            ops: wgpu::Operations { load: clear.map_or(wgpu::LoadOp::Load, wgpu::LoadOp::Clear), store: wgpu::StoreOp::Store },
        })],
        ..Default::default()
    })
}

fn texture(
    (width, height): (u32, u32),
    format: wgpu::TextureFormat,
    sample_count: u32,
    mip_level_count: u32,
    usage: wgpu::TextureUsages,
) -> wgpu::TextureDescriptor<'static> {
    wgpu::TextureDescriptor {
        label: None,
        size: wgpu::Extent3d { width, height, depth_or_array_layers: 1 },
        mip_level_count,
        sample_count,
        dimension: wgpu::TextureDimension::D2,
        format,
        usage,
        view_formats: &[],
        texture_binding_view_dimension: None,
    }
}

fn texture_bind(
    device: &wgpu::Device,
    layout: &wgpu::BindGroupLayout,
    view: &wgpu::TextureView,
    sampler: &wgpu::Sampler,
) -> wgpu::BindGroup {
    device.create_bind_group(&wgpu::BindGroupDescriptor {
        label: None,
        layout,
        entries: &[
            wgpu::BindGroupEntry { binding: 0, resource: wgpu::BindingResource::TextureView(view) },
            wgpu::BindGroupEntry { binding: 1, resource: wgpu::BindingResource::Sampler(sampler) },
        ],
    })
}

/// Puts a picture on the graphics card, with smaller copies for drawing it small if `small` says so.
fn picture(
    device: &wgpu::Device,
    queue: &wgpu::Queue,
    layout: &wgpu::BindGroupLayout,
    sampler: &wgpu::Sampler,
    size: (u32, u32),
    rgba: &[u8],
    small: bool,
) -> wgpu::BindGroup {
    let levels = if small { size.0.max(size.1).ilog2() + 1 } else { 1 };
    let usage = wgpu::TextureUsages::TEXTURE_BINDING | wgpu::TextureUsages::COPY_DST;
    let texture = device.create_texture(&texture(size, FORMAT, 1, levels, usage));
    let (mut w, mut h, mut data) = (size.0, size.1, std::borrow::Cow::Borrowed(rgba));
    for mip_level in 0..levels {
        queue.write_texture(
            wgpu::TexelCopyTextureInfo { mip_level, ..texture.as_image_copy() },
            &data,
            wgpu::TexelCopyBufferLayout { offset: 0, bytes_per_row: Some(w * 4), rows_per_image: None },
            wgpu::Extent3d { width: w, height: h, depth_or_array_layers: 1 },
        );
        if mip_level + 1 < levels {
            (w, h, data) = halve(w, h, &data);
        }
    }
    texture_bind(device, layout, &texture.create_view(&Default::default()), sampler)
}

fn halve(w: u32, h: u32, rgba: &[u8]) -> (u32, u32, std::borrow::Cow<'static, [u8]>) {
    let (nw, nh) = ((w / 2).max(1), (h / 2).max(1));
    let mut out = Vec::with_capacity((nw * nh * 4) as usize);
    for y in 0..nh {
        for x in 0..nw {
            for c in 0..4 {
                let at = |dx: u32, dy: u32| {
                    let (x, y) = ((x * 2 + dx).min(w - 1), (y * 2 + dy).min(h - 1));
                    u16::from(rgba[((y * w + x) * 4 + c) as usize])
                };
                out.push(((at(0, 0) + at(1, 0) + at(0, 1) + at(1, 1) + 2) / 4) as u8);
            }
        }
    }
    (nw, nh, out.into())
}
