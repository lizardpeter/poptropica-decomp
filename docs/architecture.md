# Architecture

## Principle: evidence before interpretation

Poptropica spans multiple runtimes and many years of content. The project therefore separates four layers:

1. **Artifact layer** — immutable identity of each preserved file/container member.
2. **Structural layer** — SWF tags, ABC blocks, AVM1 action streams, archive entries, resources.
3. **Semantic layer** — inferred engine systems, islands, scenes, NPCs, items, quests, save flags, protocols.
4. **Reconstruction layer** — clean source implementations that reproduce the semantic behavior.

A reconstruction is never allowed to replace the evidence that justified it.

## Client lineages

### AS2 / AVM1

The first reverse pass will recover action streams, timeline scripts, linkage/export names, imported libraries, sprites, and asset dependency edges. Because AS2 code frequently uses dynamic property lookup and timeline conventions, confidence must be tracked per semantic rename.

### AS3 / AVM2

DoABC blocks are the main unit. The target representation will preserve constant-pool indexes and bytecode offsets while adding namespaces, multinames, traits, classes, methods, CFGs, call edges, and semantic names.

### Haxe/HTML5

Generated JavaScript should be treated as compiled evidence rather than handwritten source. Haxe-specific runtime patterns can be normalized after exact file/function identity has been retained.

### AIR/mobile

AIR/APK/IPA packages are containers first. Embedded SWFs and web assets flow through the same analyzers as standalone artifacts. Native launchers/platform glue remain a separate boundary.

### Worlds/Unity

Unity metadata/assets are intentionally modeled as a different engine lineage. Cross-links should represent shared gameplay concepts, not imply shared implementation.

## Planned analysis pipeline

```text
corpus inventory
  -> recursive container expansion
  -> SWF structural parse
  -> AVM1 / ABC extraction
  -> bytecode CFG + call graph
  -> symbol/resource dependency graph
  -> island/runtime clustering
  -> semantic naming and confidence
  -> server-protocol reconstruction
  -> clean-room-style modern reimplementation (behavioral oracle = preserved client)
```

The phrase "clean-room-style" here describes keeping reconstructed code distinct from emitted decompiler text; it is not a claim that two independent teams are required.

## Immediate next parsers

- ZWS/LZMA SWF decompression.
- Recursive DefineSprite tag parsing.
- SymbolClass / ExportAssets / ImportAssets decoding.
- DoABC extraction and AVM2 constant-pool parser.
- DoAction / DoInitAction AVM1 instruction parser.
- ZIP/AIR/APK recursive member manifests.
