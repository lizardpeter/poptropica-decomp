// Drawings, pictures and finished layers. Colours in textures and on the target are multiplied by their alpha.

struct In {
    @location(0) pos: vec2f,
    @location(1) uv: vec2f,
    @location(2) color: vec4f,
    // kind (0 plain, 1 straight gradient, 2 round gradient, 3 picture), row of the gradient, focal point, spread
    @location(3) info: vec4f,
    // where the drawing is, on the target from -1 to 1
    @location(4) turn: vec4f,
    @location(5) shift: vec2f,
    @location(6) mul: vec4f,
    @location(7) add: vec4f,
}

struct Out {
    @builtin(position) pos: vec4f,
    @location(0) uv: vec2f,
    @location(1) @interpolate(flat) color: vec4f,
    @location(2) @interpolate(flat) info: vec4f,
    @location(3) @interpolate(flat) mul: vec4f,
    @location(4) @interpolate(flat) add: vec4f,
}

@group(0) @binding(0) var picture: texture_2d<f32>;
@group(0) @binding(1) var look: sampler;
@group(1) @binding(0) var below: texture_2d<f32>;

@vertex
fn vertex(in: In) -> Out {
    var out: Out;
    out.pos = vec4f(in.turn.xy * in.pos.x + in.turn.zw * in.pos.y + in.shift, 0.0, 1.0);
    out.uv = in.uv;
    out.color = in.color;
    out.info = in.info;
    out.mul = in.mul;
    out.add = in.add;
    return out;
}

fn tinted(c: vec4f, in: Out) -> vec4f {
    let plain = vec4f(c.rgb / max(c.a, 0.0001), c.a);
    let t = clamp(plain * in.mul + in.add, vec4f(0.0), vec4f(1.0));
    return vec4f(t.rgb * t.a, t.a);
}

fn color(in: Out) -> vec4f {
    // along a straight gradient, or out from the focal point of a round one
    let from_focus = vec2f(in.info.z, 0.0) - in.uv;
    let far = max(length(from_focus), 0.00001);
    let d = from_focus / far;
    let round = far / max(sqrt(max(1.0 - in.info.z * in.info.z * d.y * d.y, 0.0)) + in.info.z * d.x, 0.00001);
    var t = select(in.uv.x * 0.5 + 0.5, round, in.info.x == 2.0);
    if in.info.w == 1.0 {
        t = 1.0 - abs(fract(t * 0.5) * 2.0 - 1.0);
    } else if in.info.w == 2.0 {
        t = fract(t);
    }
    let ramp = vec2f((clamp(t, 0.0, 1.0) * 255.0 + 0.5) / 256.0, in.info.y);
    let textured = textureSampleBias(picture, look, select(ramp, in.uv, in.info.x == 3.0), -0.5);
    return tinted(select(textured, vec4f(in.color.rgb * in.color.a, in.color.a), in.info.x == 0.0), in);
}

@fragment
fn fragment(in: Out) -> @location(0) vec4f {
    return color(in);
}

// The blend modes that a graphics card can't do by itself: they need the colour below.
struct Two {
    above: vec4f,
    below: vec4f,
}

fn two(in: Out) -> Two {
    let above = color(in);
    let b = textureLoad(below, vec2i(in.pos.xy), 0);
    return Two(vec4f(above.rgb / max(above.a, 0.0001), above.a), vec4f(b.rgb / max(b.a, 0.0001), b.a));
}

fn blend(t: Two, mixed: vec3f) -> vec4f {
    if t.above.a <= 0.0 {
        discard;
    }
    let a = t.above.a;
    let b = t.below.a;
    let c = t.above.rgb * a * (1.0 - b) + t.below.rgb * b * (1.0 - a) + clamp(mixed, vec3f(0.0), vec3f(1.0)) * a * b;
    return vec4f(c, a + b - a * b);
}

fn hard(a: vec3f, b: vec3f) -> vec3f {
    return select(1.0 - 2.0 * (1.0 - a) * (1.0 - b), 2.0 * a * b, a < vec3f(0.5));
}

@fragment
fn hard_light(in: Out) -> @location(0) vec4f {
    let t = two(in);
    return blend(t, hard(t.above.rgb, t.below.rgb));
}

@fragment
fn overlay(in: Out) -> @location(0) vec4f {
    let t = two(in);
    return blend(t, hard(t.below.rgb, t.above.rgb));
}

@fragment
fn difference(in: Out) -> @location(0) vec4f {
    let t = two(in);
    return blend(t, abs(t.above.rgb - t.below.rgb));
}

@fragment
fn invert(in: Out) -> @location(0) vec4f {
    let t = two(in);
    return blend(t, 1.0 - t.below.rgb);
}

@fragment
fn lighten(in: Out) -> @location(0) vec4f {
    let t = two(in);
    return blend(t, max(t.above.rgb, t.below.rgb));
}

@fragment
fn darken(in: Out) -> @location(0) vec4f {
    let t = two(in);
    return blend(t, min(t.above.rgb, t.below.rgb));
}
