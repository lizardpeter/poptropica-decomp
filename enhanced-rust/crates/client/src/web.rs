//! What the page (web/index.html) calls, and what is called there.
use crate::{app, files::Files};
use wasm_bindgen::prelude::*;

#[wasm_bindgen]
extern "C" {
    /// Shows a message in place of the game.
    #[wasm_bindgen(js_name = poptropicaFailed)]
    pub fn fail(message: &str);
    /// The first room is there.
    #[wasm_bindgen(js_name = poptropicaReady)]
    pub fn ready();
    /// One of the original's files, as an ArrayBuffer.
    #[wasm_bindgen(js_name = poptropicaFile)]
    pub fn file(name: &str) -> js_sys::Promise;
}

pub fn canvas() -> Option<web_sys::HtmlCanvasElement> {
    web_sys::window()?.document()?.get_element_by_id("game")?.dyn_into().ok()
}

#[wasm_bindgen]
pub fn start() {
    console_error_panic_hook::set_once();
    let _ = console_log::init_with_level(log::Level::Info);
    if let Err(e) = app::run(Ok(Files::default())) {
        fail(&e);
    }
}
