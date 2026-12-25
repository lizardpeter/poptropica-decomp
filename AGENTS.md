# Working in poptropica-decomp

Decompilation of Poptropica's Flash clients. Read this before changing anything. Structure and method come from the sister
repos (`black-ops-2-decomp`; the Flash side from `ub-funkeys-decomp`). This repo owns its copy of the tools.

The target is the classic client, build `as2`. Build `as3` is the later one.

## The one rule: generated vs authored

| Kind | Where | Who writes it |
|---|---|---|
| **Generated** | `analysis/`, `STATUS.md` | Only the scripts in `tools/`. Never hand-edit. |
| **Authored** | `src/`, `enhanced-rust/`, `tests/`, `docs/`, `records/`, `evidence/` | People and agents. |

If a generated file is wrong, fix the script that wrote it and re-run.

## Layout

```
target.toml                 the two packages: URL, sha256, where Flashpoint kept the originals of files it edited
analysis/inventory/<build>.tsv  GENERATED every file: size, sha256, what it is, where it comes from (docs/builds.md)
analysis/swf/<build>/index.tsv  GENERATED every script of every Flash movie, and which file holds its text
analysis/swf/<build>/actionscript/  GENERATED each distinct script once, as <movie>/<script>
records/scripts.tsv         status of each reconstructed script
records/bugs.tsv            everything in the original worth fixing, for the enhanced build
records/patches.tsv         every difference of the enhanced build from the original
src/<build>/                faithful reconstruction, as <movie>/<script> (docs/as2c.md)
enhanced-rust/              the enhanced game in Rust with wgpu, native and web (its README.md). enhanced/ is reserved for C++
evidence/                   findings as data, with their sources; schemas/ describes their form
tests/swf/                  the test behind every `matches` (docs/verification.md)
docs/<topic>.md             method notes and findings: topic names, never dates
tools/                      fetch_originals.py, inventory.py, model.py, status.py, swf/ (with our ActionScript compiler)
```

`.work/` and `build/` are local scratch and ignored by git.

A script that many movies share is stored once, under the first movie that has it. To read a scene, look up its rows in
`analysis/swf/<build>/index.tsv`: `stored_as` is the path below both `analysis/swf/<build>/actionscript/` and `src/<build>/`.

## Faithful and enhanced

`src/` reproduces the original, bugs included. Never fix a bug there: add it to `records/bugs.tsv` and fix it in the enhanced
build, with a row in `records/patches.tsv`: id (`P` + 4 digits), build, script, kind (`bugfix`, `security`, `modernize`,
`feature`), description, test.

`records/bugs.tsv`: id (`B` + 4 digits), build, script, kind (`security`, `crash`, `hang`, `logic`, `ub`, `robustness`,
`limit`, `precision`, `performance`, `quality`), priority (`high`, `medium`, `low`), description, evidence, enhanced
(`planned`, `fixed <patch id>`, `keep`).

## Addresses

Movie + script path as in `index.tsv`, for example `char.swf/DefineSprite_464/frame_1/DoAction.as`.

## Status ladder

`located -> named -> typed -> decompiled -> compiles -> matches -> integrated`

`matches` needs a passing automated test. Progress is tracked only in `records/`; `STATUS.md` is computed from it.

## Running the tools

Needs Python 3.13, Java 21 or later and FFDec 26.6.0 (`FFDEC=<ffdec.jar>`).

```
python3 tools/fetch_originals.py                downloads (890 MB), checks and unpacks both packages
python3 tools/inventory.py as2
python3 tools/swf/export.py as2                 about 10 minutes; `as2 reuse` only rebuilds the index
python3 tests/swf/match.py check as2            or promote, to decompile the rest and move matches to src/
python3 tools/status.py
```

FFDec and the test each want about 5 GB of memory: do not run two at once.

## Rules

- The original game files are never committed. The repo is public; the packages are fetched and checked by hash.
- Never reconstruct from a file whose origin is `edited` or `server` (docs/builds.md).
- Libraries (`LIBRARIES` in `tools/model.py`) and the Flash player itself are not reconstructed.
- Nothing from the original is executed by the tools.
- Do not loosen the test to make a script pass.
