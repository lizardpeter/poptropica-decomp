//! The game in a window, on a computer or in a browser.
pub mod app;
mod blend;
pub mod files;
pub mod fonts;
#[cfg(target_arch = "wasm32")]
mod web;
