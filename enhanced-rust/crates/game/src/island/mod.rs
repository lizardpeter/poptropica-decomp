//! What happens on each island beyond walking and talking: the parts of a scene's script that decide something.
use crate::Game;

mod early;

/// The island and room of a new player.
pub const FIRST: (&str, &str) = ("Early", "City2");

/// A room's own rules.
pub trait Story {
    /// The room has just been entered.
    fn begin(&mut self, _: &mut Game) {}
    /// Once in every frame.
    fn tick(&mut self, _: &mut Game) {}
    /// The player stands before one of the room's talkers.
    fn reached(&mut self, _: &mut Game, _: usize) {}
    /// Something hit the player.
    fn struck(&mut self, _: &mut Game, _: usize) {}
    /// One of the room's talkers was clicked.
    fn clicked(&mut self, _: &mut Game, _: usize) {}
    /// One of the room's `spots` was clicked.
    fn pressed(&mut self, _: &mut Game, _: usize) {}
    /// Somebody has finished speaking: an actor, or after them a talker.
    fn said(&mut self, _: &mut Game, _: usize) {}
}

pub fn story(island: &str, room: &str) -> Option<Box<dyn Story>> {
    match island {
        "Early" => early::story(room),
        _ => None,
    }
}
