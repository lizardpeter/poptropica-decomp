//! What is remembered between visits. The original kept the same things in a shared object, by island.
use crate::avatar::Look;
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
pub struct Island {
    pub items: BTreeSet<u32>,
    /// Given away. Such a thing isn't found again.
    pub removed: BTreeSet<u32>,
    pub events: BTreeSet<String>,
    /// The last room, and where in it.
    pub room: Option<(String, [f64; 2])>,
    pub finished: u32,
}

#[derive(Clone, Debug, Default, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Save {
    pub look: Option<Look>,
    pub island: String,
    pub islands: BTreeMap<String, Island>,
}

impl Save {
    pub fn read(text: &str) -> Save {
        serde_json::from_str(text).unwrap_or_else(|e| {
            log::warn!("the save can't be read: {e}");
            Save::default()
        })
    }

    pub fn write(&self) -> String {
        serde_json::to_string_pretty(self).unwrap_or_default()
    }

    pub fn here(&mut self) -> &mut Island {
        self.islands.entry(self.island.clone()).or_default()
    }

    pub fn has(&self, item: u32) -> bool {
        self.islands.get(&self.island).is_some_and(|i| i.items.contains(&item))
    }

    pub fn had(&self, item: u32) -> bool {
        self.has(item) || self.islands.get(&self.island).is_some_and(|i| i.removed.contains(&item))
    }

    pub fn did(&self, event: &str) -> bool {
        self.islands.get(&self.island).is_some_and(|i| i.events.contains(event))
    }

    /// Gives away an item for an event of the story.
    pub fn hand_over(&mut self, item: u32, event: &str) {
        let here = self.here();
        here.items.remove(&item);
        here.removed.insert(item);
        here.events.insert(event.to_string());
    }
}
