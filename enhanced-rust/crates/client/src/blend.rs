//! Pictures between two frames of the game. The original moved 31 times a second; displays show at least 60 pictures.
use poptropica_movie::{Drawing, Matrix, Node, Tint};
use std::{collections::HashMap, sync::Arc};

/// Farther than this in one frame, in the view's pixels, is a jump and not a movement.
const JUMP: f32 = 120.0;

/// What is at `part` of the way (0 to 1) from one frame's scene to the next one's.
pub fn between(old: &[Node], new: &[Node], part: f32) -> Vec<Node> {
    // the same drawing may be there several times: the first belongs to the first
    let mut before: HashMap<(*const Drawing, usize), (&Matrix, &Tint)> = HashMap::new();
    let mut seen = HashMap::new();
    for node in old {
        if let Node::Draw { drawing, matrix, tint } = node {
            before.insert(nth(&mut seen, drawing), (matrix, tint));
        }
    }
    seen.clear();
    let mut groups = old.iter().filter(|n| !matches!(n, Node::Draw { .. }));
    new.iter()
        .map(|node| match node {
            Node::Draw { drawing, matrix, tint } => {
                let (matrix, tint) = match before.get(&nth(&mut seen, drawing)) {
                    Some((m, t)) if near(m, matrix) => (mix(m, matrix, part), fade(t, tint, part)),
                    _ => (*matrix, *tint),
                };
                Node::Draw { drawing: drawing.clone(), matrix, tint }
            }
            Node::Mask { mask, content } => match groups.next() {
                Some(Node::Mask { mask: m, content: c }) => {
                    Node::Mask { mask: between(m, mask, part), content: between(c, content, part) }
                }
                _ => node.clone(),
            },
            Node::Layer { content, filters, tint, blend } => match groups.next() {
                Some(Node::Layer { content: c, tint: t, .. }) => Node::Layer {
                    content: between(c, content, part),
                    filters: filters.clone(),
                    tint: fade(t, tint, part),
                    blend: *blend,
                },
                _ => node.clone(),
            },
        })
        .collect()
}

fn nth(seen: &mut HashMap<*const Drawing, usize>, drawing: &Arc<Drawing>) -> (*const Drawing, usize) {
    let key = Arc::as_ptr(drawing);
    let n = seen.entry(key).or_default();
    *n += 1;
    (key, *n)
}

fn near(Matrix(a): &Matrix, Matrix(b): &Matrix) -> bool {
    let turned = a[0] * b[0] + a[1] * b[1] < 0.0 || a[2] * b[2] + a[3] * b[3] < 0.0;
    !turned && (a[4] - b[4]).abs() < JUMP && (a[5] - b[5]).abs() < JUMP
}

fn mix(Matrix(a): &Matrix, Matrix(b): &Matrix, part: f32) -> Matrix {
    Matrix(std::array::from_fn(|i| a[i] + (b[i] - a[i]) * part))
}

fn fade(a: &Tint, b: &Tint, part: f32) -> Tint {
    let m = |a: [f32; 4], b: [f32; 4]| std::array::from_fn(|i| a[i] + (b[i] - a[i]) * part);
    Tint { mul: m(a.mul, b.mul), add: m(a.add, b.add) }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn at(drawing: &Arc<Drawing>, x: f32) -> Node {
        Node::Draw { drawing: drawing.clone(), matrix: Matrix::shift(x, 0.0), tint: Tint::NONE }
    }

    fn places(nodes: &[Node]) -> Vec<f32> {
        nodes.iter().map(|n| if let Node::Draw { matrix, .. } = n { matrix.0[4] } else { f32::NAN }).collect()
    }

    #[test]
    fn things_move_evenly_and_new_ones_appear_in_place() {
        let [a, b] = [0, 1].map(|_| Arc::new(Drawing::new(Vec::new())));
        let (old, new) = ([at(&a, 0.0), at(&a, 100.0)], [at(&b, 7.0), at(&a, 10.0), at(&a, 120.0), at(&a, 50.0)]);
        assert_eq!(places(&between(&old, &new, 0.5)), [7.0, 5.0, 110.0, 50.0]);
        assert_eq!(places(&between(&old, &[at(&a, 500.0)], 0.5)), [500.0]);
    }
}
