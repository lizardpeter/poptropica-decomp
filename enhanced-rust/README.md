# Poptropica, enhanced

The classic game rebuilt in Rust with wgpu: a native program, and WebAssembly with WebGPU (WebGL2 where there is none). No Flash,
and no Flash emulator: the rules are ported by hand from the verified scripts in `../src/as2`, and the original's own movies
supply the drawings.

**Playable now:** Early Poptropica, all twelve rooms, from arrival to medallion. Other islands aren't open yet.

## What is needed

The original's files, which are not in this repository. `python3 tools/fetch_originals.py as2` puts them in
`.work/originals/as2/files`, where the program and the tests look by themselves. Otherwise put them in a folder `files` next to
the program, or name their folder when starting it.

```
cargo run --release                                                # native
crates/client/build-web.sh ../.work/originals/as2/files            # browser: dist/, with the files that Early Poptropica needs
python3 -m http.server -d dist
```

Without files in it, the page asks for the folder; the files stay on the device. `?files=<address>` takes them from elsewhere.
Don't put a `dist/` with the original's files on a public server.

## Playing

| | |
|---|---|
| Walk, jump, climb | Hold the mouse button or a finger where to go, as in the original; or arrow keys, WASD, Space |
| Talk, enter, look | Click |
| Backpack | Click it, or B |
| Close a card or picture | Click, Escape or Enter |
| Full screen | F11 |

The save is `poptropica-enhanced/save.json` in the user's data folder (`%APPDATA%`, `~/.local/share`,
`~/Library/Application Support`), or in the browser's local storage.

## How it is made

| Crate | |
|---|---|
| `movie` | Reads Flash movies: shapes, text, timelines, and the plain facts that scripts state (`facts.rs`). Runs no scripts. |
| `render` | Draws a scene of vectors with wgpu |
| `game` | The rules. `actor.rs` movement, `room.rs` reads any island's rooms, `island/` what each island decides, `front.rs` cards and pointer |
| `client` | The window, input, files and saving, native and in a browser |

`movie` and `render` come from `ub-funkeys-decomp/enhanced-rust`. The game moves 31 times a second like the original;
`client/src/blend.rs` draws the pictures in between. Every difference from the original is a row in
[`records/patches.tsv`](../records/patches.tsv).

Rooms, exits, people, their looks and most of what they say are read from the original's movies, so another island needs only its
own rules: a file in `game/src/island/` like `early.rs`.

`cargo run --release --example play` plays without a window and saves pictures; its first lines say how. `cargo test` finishes
the island and uses every exit, if the original's files are there.

## Not there yet

- Sounds, and any island but Early Poptropica
- Choosing clothes (a new player's look is random), and other players in the common room
- The arcade's games
- The hidden item 3121 of a later promotion in the city
- Pushed crates and flower pots move by simplified rules: they ignore water, ladders and wind, which their rooms don't have
