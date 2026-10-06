# poptropica-reverse

Evidence-driven reverse engineering and preservation tooling for Poptropica clients and content.

## Scope

The project tracks the major client families separately while linking semantically equivalent game systems across them:

- **Flash AS2 / AVM1** — early/classic Poptropica.
- **Flash AS3 / AVM2** — later Flash/SUI-era Poptropica.
- **Haxe/HTML5** — post-Flash browser client.
- **AIR/mobile** — packaged mobile clients and embedded resources.
- **Worlds/Unity** — a separate runtime lineage, linked only where semantics genuinely overlap.

## Evidence rule

An extracted asset or decompiler listing is not automatically considered "reversed". Every finding should retain enough provenance to reproduce it: source artifact hash, exact member/path, offsets or symbol identity, raw evidence, confidence, and semantic interpretation.

Original copyrighted game data should not be committed unless redistribution is permitted. The normal workflow stores manifests, hashes, schemas, and derived analysis while raw corpora remain outside Git.

## Workspace

```
crates/
  poptropica-corpus/   # deterministic corpus hashing + file/SWF inventory
  poptropica-swf/      # native SWF structure/tag evidence parser
docs/
  architecture.md
  evidence-model.md
schemas/
  corpus-manifest.schema.json
evidence/
  manifests/           # generated inventories (small/derived only)
```

## First runnable milestone

The initial scanner already targets the questions that must be answered before semantic decompilation:

- what artifacts exist and their SHA-256 identities;
- which artifacts are SWF/ZIP/AIR/APK/PE/image/audio/web assets;
- SWF compression, version, stage rectangle, frame rate, frame count;
- every SWF tag code, logical uncompressed byte range, and length;
- whether a SWF contains AVM1 actions, AVM2 ABC, imports/exports, symbol classes, sprites, images, audio, video, fonts, or binary payloads.

Run:

```text
cargo run -p poptropica-corpus -- <path-to-preserved-poptropica-corpus> evidence/manifests/corpus.json
```

The manifest format is versioned so later AVM1/AVM2 decompilers and island classifiers can add evidence without destroying the base artifact identity.

## Reconstruction model

```text
artifact
  -> container member
  -> SWF tag / script unit
  -> symbol / class / function
  -> semantic entity
  -> island / scene / NPC / item / quest / network operation
  -> cross-version equivalent
```

This is designed to map naturally into the existing universal reverse-engineering graph while still keeping raw observations distinct from inferred semantics.

## Current status

Repository bootstrapped. Native CWS/FWS SWF structural inventory and deterministic corpus manifests are implemented. No Poptropica corpus has been imported yet.
