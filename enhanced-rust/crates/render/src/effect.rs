//! Flash's filters as passes on the graphics card.
use poptropica_movie::Filter;

#[repr(C)]
#[derive(Clone, Copy, Debug, PartialEq, bytemuck::Pod, bytemuck::Zeroable)]
pub struct Settings {
    pub a: [f32; 4],
    pub b: [f32; 4],
    pub c: [f32; 4],
    pub colors: [[f32; 4]; 16],
    pub ratios: [[f32; 4]; 4],
}

const EMPTY: Settings = Settings { a: [0.0; 4], b: [0.0; 4], c: [0.0; 4], colors: [[0.0; 4]; 16], ratios: [[0.0; 4]; 4] };

pub enum Effect {
    /// Each pass works on the result of the one before.
    Blur(Vec<Settings>),
    Matrix(Settings),
    /// Works on the picture and a blurred copy of it.
    Edge {
        blur: Vec<Settings>,
        edge: Settings,
    },
}

/// How far around an object its filters can reach, in pixels of the target.
pub fn reach(filters: &[Filter], scale: f32) -> f32 {
    let blur = |x: swf::Fixed16, y: swf::Fixed16, passes: u8| x.to_f32().max(y.to_f32()) * f32::from(passes.max(1)) / 2.0;
    let far = |f: &Filter| match f {
        Filter::BlurFilter(f) => blur(f.blur_x, f.blur_y, f.num_passes()),
        Filter::GlowFilter(f) => blur(f.blur_x, f.blur_y, f.num_passes()),
        Filter::DropShadowFilter(f) => blur(f.blur_x, f.blur_y, f.num_passes()) + f.distance.to_f32().abs(),
        Filter::BevelFilter(f) => blur(f.blur_x, f.blur_y, f.num_passes()) + f.distance.to_f32().abs(),
        Filter::GradientGlowFilter(f) | Filter::GradientBevelFilter(f) => {
            blur(f.blur_x, f.blur_y, f.num_passes()) + f.distance.to_f32().abs()
        }
        Filter::ColorMatrixFilter(_) | Filter::ConvolutionFilter(_) => 0.0,
    };
    filters.iter().map(far).sum::<f32>() * scale + 2.0
}

fn blur(x: swf::Fixed16, y: swf::Fixed16, passes: u8, scale: f32, size: (u32, u32)) -> Vec<Settings> {
    let mut out = Vec::new();
    let (x, y) = (x.to_f32() * scale, y.to_f32() * scale);
    for _ in 0..passes.max(1) {
        if x > 1.0 {
            out.push(Settings { a: [1.0 / size.0 as f32, 0.0, x, 0.0], ..EMPTY });
        }
        if y > 1.0 {
            out.push(Settings { a: [0.0, 1.0 / size.1 as f32, y, 0.0], ..EMPTY });
        }
    }
    out
}

fn color(c: &swf::Color) -> [f32; 4] {
    [c.r, c.g, c.b, c.a].map(|v| f32::from(v) / 255.0)
}

struct Edge<'a> {
    angle: f32,
    distance: f32,
    strength: f32,
    bevel: bool,
    inside: bool,
    outside: bool,
    alone: bool,
    stops: &'a [(f32, [f32; 4])],
}

impl Edge<'_> {
    fn settings(&self, scale: f32, size: (u32, u32)) -> Settings {
        let far = self.distance * scale;
        let flag = |b: bool| f32::from(u8::from(b));
        let mut out = Settings {
            a: [
                self.angle.cos() * far / size.0 as f32,
                self.angle.sin() * far / size.1 as f32,
                self.strength,
                flag(self.bevel),
            ],
            b: [flag(self.inside), flag(self.outside), flag(self.alone), 0.0],
            c: [self.stops.len().min(16) as f32, 0.0, 0.0, 0.0],
            ..EMPTY
        };
        for (i, (at, color)) in self.stops.iter().take(16).enumerate() {
            out.colors[i] = *color;
            out.ratios[i / 4][i % 4] = *at;
        }
        out
    }
}

/// `scale` is from pixels of the movie to pixels of the target; `size` is the target's.
pub fn effects(filters: &[Filter], scale: f32, size: (u32, u32)) -> Vec<Effect> {
    let clear = |c: [f32; 4]| [c[0], c[1], c[2], 0.0];
    let mut out = Vec::new();
    for f in filters {
        match f {
            Filter::BlurFilter(f) => out.push(Effect::Blur(blur(f.blur_x, f.blur_y, f.num_passes(), scale, size))),
            Filter::ColorMatrixFilter(f) => {
                let mut s = EMPTY;
                for (i, row) in f.matrix.as_chunks::<5>().0.iter().enumerate() {
                    s.colors[i] = [row[0], row[1], row[2], row[3]];
                    s.colors[4][i] = row[4] / 255.0;
                }
                out.push(Effect::Matrix(s));
            }
            Filter::GlowFilter(f) => {
                let c = color(&f.color);
                let edge = Edge {
                    angle: 0.0,
                    distance: 0.0,
                    strength: f.strength.to_f32(),
                    bevel: false,
                    inside: f.is_inner(),
                    outside: !f.is_inner(),
                    alone: f.is_knockout(),
                    stops: &[(0.0, clear(c)), (1.0, c)],
                };
                out.push(Effect::Edge {
                    blur: blur(f.blur_x, f.blur_y, f.num_passes(), scale, size),
                    edge: edge.settings(scale, size),
                });
            }
            Filter::DropShadowFilter(f) => {
                let c = color(&f.color);
                let edge = Edge {
                    angle: f.angle.to_f32(),
                    distance: f.distance.to_f32(),
                    strength: f.strength.to_f32(),
                    bevel: false,
                    inside: f.is_inner(),
                    // a hidden object leaves its whole shadow
                    outside: !f.is_inner() && !(f.hide_object() && !f.is_knockout()),
                    alone: f.is_knockout() || f.hide_object(),
                    stops: &[(0.0, clear(c)), (1.0, c)],
                };
                out.push(Effect::Edge {
                    blur: blur(f.blur_x, f.blur_y, f.num_passes(), scale, size),
                    edge: edge.settings(scale, size),
                });
            }
            Filter::BevelFilter(f) => {
                let (light, dark) = (color(&f.highlight_color), color(&f.shadow_color));
                let edge = Edge {
                    angle: f.angle.to_f32(),
                    distance: f.distance.to_f32(),
                    strength: f.strength.to_f32(),
                    bevel: true,
                    inside: f.is_inner() || f.is_on_top(),
                    outside: !f.is_inner() || f.is_on_top(),
                    alone: f.is_knockout(),
                    stops: &[(0.0, light), (0.5, clear(light)), (0.5, clear(dark)), (1.0, dark)],
                };
                out.push(Effect::Edge {
                    blur: blur(f.blur_x, f.blur_y, f.num_passes(), scale, size),
                    edge: edge.settings(scale, size),
                });
            }
            Filter::GradientGlowFilter(g) | Filter::GradientBevelFilter(g) => {
                let bevel = matches!(f, Filter::GradientBevelFilter(_));
                let stops: Vec<_> = g.colors.iter().map(|r| (f32::from(r.ratio) / 255.0, color(&r.color))).collect();
                let edge = Edge {
                    angle: g.angle.to_f32(),
                    distance: g.distance.to_f32(),
                    strength: g.strength.to_f32(),
                    bevel,
                    inside: g.is_inner() || g.is_on_top(),
                    outside: !g.is_inner() || g.is_on_top(),
                    alone: g.is_knockout(),
                    stops: &stops,
                };
                out.push(Effect::Edge {
                    blur: blur(g.blur_x, g.blur_y, g.num_passes(), scale, size),
                    edge: edge.settings(scale, size),
                });
            }
            // The game has none.
            Filter::ConvolutionFilter(_) => {}
        }
    }
    out
}
