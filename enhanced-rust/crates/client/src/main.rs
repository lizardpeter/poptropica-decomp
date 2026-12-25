//! `Poptropica [folder of the original's files]`
#![cfg_attr(windows, windows_subsystem = "windows")]

#[cfg(not(target_arch = "wasm32"))]
fn main() {
    env_logger::Builder::from_env(env_logger::Env::default().default_filter_or("warn")).init();
    let files = poptropica::files::Files::find(std::env::args().nth(1));
    if let Err(e) = poptropica::app::run(files) {
        eprintln!("{e}");
        std::process::exit(1);
    }
}

#[cfg(target_arch = "wasm32")]
fn main() {}
