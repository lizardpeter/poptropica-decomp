# Poptropica client layout

This document records layout facts that are useful for reverse-engineering strategy before a local corpus is ingested. It deliberately separates observed preservation/client structure from later semantic interpretation.

## AS2 / AVM1 generation

The classic AS2 island set covers the older Flash-era islands through Back Lot Island. The initial reverse pass should expect heavier reliance on timeline scripts, imported/exported symbols, nested sprites, linkage names, and dynamic ActionScript behavior.

For AS2, the important unit is not merely "one SWF = one island." A complete dependency walk must follow imported libraries and recursively inspect nested `DefineSprite` timelines and action streams.

## AS3 / AVM2 generation

The later Flash client uses a more structured scene layout:

```text
assets/
  scenes/
    <island>/
      <scene>/
        ... SWF scene/layer assets ...

data/
  scenes/
    <island>/
      <scene>/
        ... XML scene data ...
```

Preservation/community filesystem research indicates that reusable code was moved heavily into a shared Shell/core SWF, while individual scenes are assembled from multiple SWFs and XML metadata. Pickup/touch items may also live in island-level `items` directories.

Reverse-engineering implication:

```text
scene semantics != one SWF
scene semantics = shared shell code
                + island XML
                + scene XML
                + scene/layer SWFs
                + item assets
                + runtime/save state
```

The manifest/importer must therefore create explicit relationships between XML records and their referenced SWFs rather than decompiling each SWF independently.

## Haxe / HTML5 generation

The Haxe client retains much of the AS3 scene organization conceptually, but scene data can be bundled into `.bundle.xml` files and some layer organization is collapsed.

A Haxe file should be treated as compiled/generated evidence unless original Haxe source is actually present. Generated JavaScript symbols may still provide valuable cross-version semantic names.

## Steam / Flashpoint distinctions

The Steam AS3 distribution is important because preservation research reports that it contains scene files omitted from the Flashpoint AS3 curation. Flashpoint is still valuable because it preserves both an AS2 curation and a later Poptropica curation, along with offline-compatibility changes.

Those modifications must be tracked separately:

```text
original/preserved game bytes
        |
        +-- exact upstream identity when known
        |
        +-- preservation patch / offline compatibility delta
```

A patched Flashpoint file must never silently replace the original identity in the evidence graph.

## Save data

AS2 and later clients use materially different runtime generations, but preservation tooling demonstrates that account/island progress can be represented and converted outside the original servers. Save files and local shared-object state are therefore first-class evidence.

The reverse should recover:

- field names and storage locations;
- island completion/progress flags;
- item/inventory state;
- costume/avatar state;
- client-generation conversion behavior;
- local vs server-authoritative boundaries.

## Corpus priorities

Highest-value inputs, in order:

1. complete Flashpoint Poptropica AS2 curation files;
2. complete Flashpoint later/AS3 curation files;
3. Steam Poptropica installation;
4. browser caches or archived official site assets;
5. AIR/APK/mobile packages;
6. Haxe/HTML5 downloaded assets;
7. Poptropica Worlds/Unity files, kept as a separate runtime lineage.

Every imported byte should be SHA-256 pinned before semantic analysis.
