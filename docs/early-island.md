# Early Poptropica AS2 reconstruction

This is the first island-wide reverse pass using the preserved AS2 scene SWFs, ordinary `DoAction` streams, and `PlaceObject2` clip-event action records.

## Island corpus

The preserved `scenes/islandEarly/` directory contains 15 SWFs:

- 12 numbered gameplay/common-room scenes
- 3 advertisement-transition wrapper scenes

Across the 15 files:

- **830** nested `DefineSprite` timelines
- **261** ordinary `DoAction` streams
- **22,352** decoded ordinary AVM1 actions

`PlaceObject2` clip-event actions are tracked separately because they hold important per-instance metadata such as exits.

## Canonical room table

The room numbering recovered from each scene's initialization script is complete and contiguous:

| Room | SWF | Display name | Base ground | Bounds (L, R, U, D) |
| ---: | --- | --- | ---: | --- |
| 0 | `sceneGiant.swf` | The Purple Giant | 1000 | 0, 2064, 0, 700 |
| 1 | `sceneGarden.swf` | Giant's Garden | 1200 | 0, 2600, 0, 950 |
| 2 | `sceneGraveyard.swf` | Aircraft Graveyard | 1200 | 0, 2600, 0, 950 |
| 3 | `sceneCity.swf` | Poptropica Towers | 1572 | 0, 3700, 0, 1370 |
| 4 | `sceneCity2.swf` | Main Street | 1482 | 0, 3150, 0, 1320 |
| 5 | `sceneJamestown.swf` | Early Poptropica | 1100 | 0, 4000, 0, 850 |
| 6 | `sceneDark.swf` | Dark Room | 2156 | 0, 2400, 0, 2200 |
| 7 | `scenePit.swf` | The Pit | 1719 | 0, 1037, 0, 1719 |
| 8 | `sceneBalance.swf` | Storage Cavern | 1800 | 0, 1964, 0, 1600 |
| 9 | `sceneMuseum.swf` | The Museum | 767 | 0, 1200, 0, 800 |
| 10 | `sceneCommon.swf` | PopShop | 680 | 0, 700, 0, 700 |
| 11 | `sceneArcade.swf` | Arcade | 760 | 0, 796, 0, 782 |

All numbered scenes use gravity `1.5` and currently initialize `hasItems = false`.

The three wrapper scenes are:

- `sceneAdGroundH.swf` — Ad Ground Horizontal
- `sceneAdUnderH.swf` — Ad Underground Horizontal
- `sceneAdSkyH.swf` — Ad Sky Horizontal

## Why exit data was initially invisible

Most scene-wide logic is stored in ordinary `DoAction` tags, but exit instances use `PlaceObject2` with `ClipActions`.

Their `Load` event handlers assign variables such as:

```text
desc
labelText
angle
scale
leftExit
rightExit
MMORoom
```

For a direct exit, `desc` is an array of:

```text
[destinationScene, destinationX, destinationY]
```

Horizontal advertisement wrappers also receive:

```text
leftExit  = [scene, x, y]
rightExit = [scene, x, y]
```

The new `tools/swf/as2_clip_actions.py` decoder recovers these assignments directly from AVM1.

## Normalized room graph

Advertisement wrappers are collapsed below to show the actual gameplay-room destination.

### Main Street — City2

```text
City2 -> Common      spawn (470, 655)    "COMMON ROOM"
City2 -> Museum      spawn (615, 740)    "ENTER"
City2 -> Jamestown   spawn (30, 800)     via AdGroundH / "GO RIGHT"
City2 -> Pit         spawn (810, 90)     "GO DOWN"
City2 -> City        spawn (3670, 1330)  via AdGroundH / "GO LEFT"
City2 -> Arcade      spawn (396, 342)    "ENTER"
```

### Poptropica Towers — City

```text
City -> City2        spawn (15, 1220)    via AdGroundH / "GO RIGHT"
City -> Giant        spawn (180, 632)    "GO UP"
City -> Dark         spawn (1182, 102)   "GO DOWN"
```

### The Pit — Pit

```text
Pit -> City2         spawn (738, 1220)   "GO UP"
Pit -> Dark          spawn (2356, 2125)  via AdUnderH / "GO LEFT"
```

### Dark Room — Dark

```text
Dark -> Pit          spawn (20, 1670)    via AdUnderH / "GO RIGHT"
Dark -> City         spawn (2295, 1330)  "GO UP"
```

### Early Poptropica village — Jamestown

```text
Jamestown -> Balance  spawn (1690, 114)  "GO DOWN"
Jamestown -> City2    spawn (3130, 1220) via AdGroundH / "GO LEFT"
```

### Storage Cavern — Balance

```text
Balance -> Jamestown  spawn (2458, 800)  "GO UP"
```

### Giant — Giant

```text
Giant -> City         spawn (462, 70)    "GO DOWN"
Giant -> Garden       spawn (15, 900)    via AdSkyH / "GO RIGHT"
```

### Giant's Garden — Garden

```text
Garden -> Giant       spawn (2040, 632)  via AdSkyH / "GO LEFT"
Garden -> Graveyard   spawn (30, 885)    via AdSkyH / "GO RIGHT"
Garden -> City2       spawn (1768, -600) "GO DOWN"
```

The `Garden -> City2` path is the only asymmetric normal-room edge recovered in this pass. There is no corresponding `City2 -> Garden` exit record.

### Aircraft Graveyard — Graveyard

```text
Graveyard -> Garden   spawn (2540, 900) via AdSkyH / "GO LEFT"
```

### Museum

```text
Museum -> City2       spawn (428, 1220) "EXIT"
```

### PopShop common room

```text
Common -> City2       spawn (1274, 1220) "EXIT"
```

### Arcade

```text
Arcade -> City2       spawn (2396, 1220) "EXIT"
```

## Advertisement transition wrappers

The horizontal wrapper behavior is explicit in the placing scene.

Example: Main Street's eastbound exit:

```text
desc      = ["AdGroundH", 46, 815]
scale     = -100
labelText = "GO RIGHT"

leftExit  = ["City2", 3130, 1220]
rightExit = ["Jamestown", 30, 800]
```

The wrapper itself exposes `leftAd` and `rightAd` exits. Similar contracts are used by `AdUnderH` and `AdSkyH`.

This means advertisement interstitials can be represented in the reconstruction as a generic transition node with explicit source-side and destination-side exit descriptors rather than as hard-coded island logic.

## Scene complexity

The island is not uniform.

`sceneCity.swf` is a major outlier: it contains **9,521 ordinary AVM1 actions** and locally defines a broad legacy movement/collision/scene subsystem including functions such as:

```text
hitTests
movement
loadScene
loadSceneInternal
exitRoom
exitRoomInternal
groundHit
wallHit
platformHit
climbHit
swimHit
teleportHit
springHit
windColumnHit
saveChangedLook
```

`sceneBalance.swf` similarly carries **4,272** AVM1 actions and a substantial movement/collision/minigame layer.

By contrast, `sceneCity2.swf` contains only 927 ordinary actions and leans much more heavily on the shared `gameplay.swf` runtime.

This suggests multiple generations/styles of AS2 scene authoring survived together inside the same island corpus. The reconstruction should preserve the observed behavior while factoring identical semantics into the universal scene runtime.

## Next frontier

1. decode all `PlaceObject2` clip-action event bodies, not only literal exit metadata;
2. associate each placed exit/item/collision instance with its exported symbol and placement matrix;
3. recover item IDs and island progress flags;
4. reconstruct the `sceneCity.swf` legacy movement/transition layer and compare it against shared `gameplay.swf`;
5. identify the actual completion condition and medallion-award path for Early Poptropica;
6. emit the island as a source-neutral room/entity/transition graph for later modern replay.
