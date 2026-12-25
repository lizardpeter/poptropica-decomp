//! The original's movies, as they arrive. Reading a file may take a while in a browser, so the game asks, and goes on.
use poptropica_movie::Movie;
use std::{
    collections::{HashMap, HashSet},
    sync::Arc,
};

#[derive(Default)]
pub struct Files {
    have: HashMap<String, Option<Arc<Movie>>>,
    asked: HashSet<String>,
    wanted: Vec<String>,
}

impl Files {
    /// A movie by its path in the original's folder. None while it isn't there yet, `Some(None)` if there is no such file.
    pub fn get(&mut self, path: &str) -> Option<Option<Arc<Movie>>> {
        if let Some(m) = self.have.get(path) {
            return Some(m.clone());
        }
        if self.asked.insert(path.to_string()) {
            self.wanted.push(path.to_string());
        }
        None
    }

    /// The files to fetch next.
    pub fn wanted(&mut self) -> Vec<String> {
        std::mem::take(&mut self.wanted)
    }

    pub fn supply(&mut self, path: &str, file: Result<Vec<u8>, String>) {
        let movie = file.and_then(|f| Movie::read(&f, &|_| None));
        let movie = movie.inspect_err(|e| log::warn!("{path}: {e}")).ok().map(Arc::new);
        self.have.insert(path.to_string(), movie);
    }

    /// Lets go of rooms, which are large, except one.
    pub fn forget_rooms(&mut self, keep: &str) {
        self.have.retain(|path, _| !path.starts_with("scenes/") || path == keep);
        self.asked.retain(|path| !path.starts_with("scenes/") || path == keep);
    }
}
