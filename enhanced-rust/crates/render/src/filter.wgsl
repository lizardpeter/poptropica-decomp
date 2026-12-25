// Flash's filters, one pass at a time. Colours are multiplied by their alpha.

struct Settings {
    // blur: step in texture units (x, y), width in pixels. Edges: way to the shadow in texture units, strength, 1 for a bevel
    a: vec4f,
    // edges: 1 for inside, 1 for outside, 1 to leave the object out, 1 to draw on top of the object
    b: vec4f,
    // number of stops
    c: vec4f,
    // edges: colours of the stops, not multiplied. Colour matrix: its rows, then what is added
    colors: array<vec4f, 16>,
    ratios: array<vec4f, 4>,
}

@group(0) @binding(0) var source: texture_2d<f32>;
@group(0) @binding(1) var look: sampler;
@group(1) @binding(0) var<uniform> s: Settings;
@group(2) @binding(0) var blurred: texture_2d<f32>;
@group(2) @binding(1) var blurred_look: sampler;

struct Out {
    @builtin(position) pos: vec4f,
    @location(0) uv: vec2f,
}

@vertex
fn vertex(@builtin(vertex_index) i: u32) -> Out {
    let p = vec2f(f32((i << 1u) & 2u), f32(i & 2u));
    return Out(vec4f(p.x * 2.0 - 1.0, 1.0 - p.y * 2.0, 0.0, 1.0), p);
}

@fragment
fn copy(in: Out) -> @location(0) vec4f {
    return textureSampleLevel(source, look, in.uv, 0.0);
}

@fragment
fn blur(in: Out) -> @location(0) vec4f {
    let half = s.a.z * 0.5;
    let reach = i32(ceil(half - 0.5));
    var sum = vec4f(0.0);
    for (var i = -reach; i <= reach; i++) {
        let weight = clamp(half + 0.5 - abs(f32(i)), 0.0, 1.0);
        sum += textureSampleLevel(source, look, in.uv + s.a.xy * f32(i), 0.0) * weight;
    }
    return sum / s.a.z;
}

@fragment
fn matrix(in: Out) -> @location(0) vec4f {
    let c = textureSampleLevel(source, look, in.uv, 0.0);
    let p = vec4f(c.rgb / max(c.a, 0.0001), c.a);
    let m = vec4f(dot(s.colors[0], p), dot(s.colors[1], p), dot(s.colors[2], p), dot(s.colors[3], p)) + s.colors[4];
    let out = clamp(m, vec4f(0.0), vec4f(1.0));
    return vec4f(out.rgb * out.a, out.a);
}

fn stop(t: f32) -> vec4f {
    let count = i32(s.c.x);
    var color = s.colors[0];
    var start = s.ratios[0].x;
    for (var i = 1; i < count; i++) {
        let to = s.ratios[i / 4][i % 4];
        if t > start {
            color = mix(s.colors[i - 1], s.colors[i], clamp((t - start) / max(to - start, 0.0001), 0.0, 1.0));
        }
        start = to;
    }
    return vec4f(color.rgb * color.a, color.a);
}

// glows, shadows and bevels
@fragment
fn edge(in: Out) -> @location(0) vec4f {
    let object = textureSampleLevel(source, look, in.uv, 0.0);
    let one = textureSampleLevel(blurred, blurred_look, in.uv - s.a.xy, 0.0).a;
    let other = textureSampleLevel(blurred, blurred_look, in.uv + s.a.xy, 0.0).a;
    let inside = s.b.x > 0.0;
    let outside = s.b.y > 0.0;
    var t: f32;
    if s.a.w > 0.0 {
        t = 0.5 - clamp((other - one) * s.a.z, -1.0, 1.0) * 0.5;
    } else if inside {
        t = clamp((1.0 - one) * s.a.z, 0.0, 1.0);
    } else {
        t = clamp(one * s.a.z, 0.0, 1.0);
    }
    var light = stop(t);
    if inside && !outside {
        light *= object.a;
    } else if outside && !inside {
        light *= 1.0 - object.a;
    }
    if s.b.z > 0.0 {
        return light;
    }
    if outside && !inside {
        return light + object;
    }
    return light + object * (1.0 - light.a);
}
