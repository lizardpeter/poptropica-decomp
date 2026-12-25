//! Poptropica's rules, ported from the verified scripts in `../src/as2`. Knows nothing of windows, graphics cards or files.
pub mod actor;
pub mod avatar;
pub mod chance;
mod clothes;
mod files;
mod front;
mod game;
mod island;
pub mod pose;
pub mod room;
pub mod save;
mod say;
mod things;

pub use files::Files;
pub use game::{Game, HEIGHT, Input, RATE};
