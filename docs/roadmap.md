# Roadmap

1. **Done:** both packages pinned and checked, Flashpoint's edits undone ([builds](builds.md)); all code decompiled.
2. **Done, except 38 scripts:** the classic client compiles back to the original bytes ([as2c](as2c.md)).
3. **Understand the classic client:** the shared runtime ([as2-runtime](as2-runtime.md), [scene-runtime](scene-runtime.md),
   [scene-transitions](scene-transitions.md), [movement-revisions](movement-revisions.md)), then island by island. Early
   Poptropica is done ([early-island](early-island.md), [early-island-quests](early-island-quests.md)); its rooms, limits and
   exits as data in `evidence/early-island.json`.
4. **The server:** the requests the client makes and the answers it expects, from the client's side. The original server code
   is gone.
5. **ActionScript 3:** `game/Shell.swf`. `webkinz-reverse` has tools that compile ActionScript 3 and compare it
   (`tools/recon/`), the starting point here.
6. **Enhanced build.** Native, without Flash. Scope and targets to be decided; `a-christmas-santa-decomp`,
   `care-vtech-reverse` and `webkinz-reverse` do it in Rust with wgpu, for Windows and the web.
