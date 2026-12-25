//! Where the original game's files come from, and where the save goes.

/// The original's files: a folder on a computer. In a browser the page knows how to get them.
#[derive(Clone, Debug, Default)]
pub struct Files(pub String);

#[cfg(not(target_arch = "wasm32"))]
mod native {
    use super::Files;
    use std::path::PathBuf;

    impl Files {
        /// The folder that was named, or one of the usual places: next to the program, or in this repository.
        pub fn find(named: Option<String>) -> Result<Files, String> {
            if let Some(f) = named {
                return if is_there(&f) { Ok(Files(f)) } else { Err(format!("{f} doesn't hold the original's char.swf")) };
            }
            let beside =
                std::env::current_exe().ok().and_then(|e| Some(e.parent()?.join("files").to_string_lossy().into_owned()));
            let usual = ["files", ".", ".work/originals/as2/files", "../.work/originals/as2/files"].map(str::to_string);
            let found = beside.into_iter().chain(usual).find(|f| is_there(f));
            found.map(Files).ok_or_else(|| {
                "The original game's files are needed: put them in a folder named \"files\" next to this program, or start it with \
                 their folder's name. See README.md."
                    .to_string()
            })
        }

        pub fn read(&self, name: &str) -> Result<Vec<u8>, String> {
            let path = format!("{}/{name}", self.0.trim_end_matches(['/', '\\']));
            std::fs::read(&path).map_err(|e| format!("{path}: {e}"))
        }
    }

    fn is_there(folder: &str) -> bool {
        std::path::Path::new(folder).join("char.swf").exists()
    }

    fn save_path() -> Option<PathBuf> {
        let folder = |name: &str| std::env::var_os(name).filter(|v| !v.is_empty()).map(PathBuf::from);
        let data = if cfg!(windows) {
            folder("APPDATA")
        } else if cfg!(target_os = "macos") {
            folder("HOME").map(|h| h.join("Library/Application Support"))
        } else {
            folder("XDG_DATA_HOME").or_else(|| folder("HOME").map(|h| h.join(".local/share")))
        };
        Some(data?.join("poptropica-enhanced").join("save.json"))
    }

    pub fn load() -> Option<String> {
        std::fs::read_to_string(save_path()?).ok()
    }

    pub fn store(save: &str) {
        let Some(path) = save_path() else { return };
        // written whole beside the old one first, so that a crash can't lose both
        let new = path.with_extension("new");
        let written = path
            .parent()
            .map_or(Ok(()), std::fs::create_dir_all)
            .and_then(|()| std::fs::write(&new, save))
            .and_then(|()| std::fs::rename(&new, &path));
        if let Err(e) = written {
            log::error!("{}: {e}", path.display());
        }
    }
}

#[cfg(not(target_arch = "wasm32"))]
pub use native::{load, store};

#[cfg(target_arch = "wasm32")]
mod browser {
    use super::Files;
    use wasm_bindgen_futures::JsFuture;

    const KEY: &str = "poptropica-enhanced";

    impl Files {
        pub async fn fetch(&self, name: &str) -> Result<Vec<u8>, String> {
            let data = JsFuture::from(crate::web::file(name)).await;
            data.map(|d| js_sys::Uint8Array::new(&d).to_vec()).map_err(|e| format!("{name}: {e:?}"))
        }
    }

    fn storage() -> Option<web_sys::Storage> {
        web_sys::window()?.local_storage().ok()?
    }

    pub fn load() -> Option<String> {
        storage()?.get_item(KEY).ok()?
    }

    pub fn store(save: &str) {
        // some browsers forbid it, and then a visit is only remembered while the page is open
        if storage().and_then(|s| s.set_item(KEY, save).ok()).is_none() {
            log::warn!("this browser keeps no saves");
        }
    }
}

#[cfg(target_arch = "wasm32")]
pub use browser::{load, store};
