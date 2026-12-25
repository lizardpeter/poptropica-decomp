# poptropica-decomp

Decompilation of Poptropica's Flash clients. The aim is a faithful reconstruction first, then an enhanced build.

- **Classic client (`as2`)**: ActionScript 2, the islands up to Back Lot Island. The target. Nearly all of its code compiles
  back to the original bytes.
- **Later client (`as3`)**: ActionScript 3, `game/Shell.swf` with XML data. Decompiled; only the classic code
  that comes with it is reconstructed.
- **Enhanced build** ([enhanced-rust/](enhanced-rust/README.md)): the classic game in Rust with wgpu, native and in a browser.
  Early Poptropica can be played to the end.

Progress is in [STATUS.md](STATUS.md), how to work here in [AGENTS.md](AGENTS.md), and the plan in
[docs/roadmap.md](docs/roadmap.md).
