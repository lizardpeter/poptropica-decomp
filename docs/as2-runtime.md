# AS2 runtime reconstruction

Status: first executable AVM1 reverse pass, based on preserved original core SWFs plus Early Poptropica's `sceneCity2.swf`.

## Decoder corrections

Two AVM1 details are now handled explicitly by `tools/swf/as2_avm1_census.py`:

1. `DefineFunction` / `DefineFunction2` function bodies follow the action header and must be parsed as a nested action block of `codeSize` bytes rather than as ordinary outer actions.
2. Nested function bodies use the surrounding AVM1 constant pool. Constant-pool indexes must therefore be resolved with the inherited pool unless a nested `ConstantPool` replaces it.

The tool also recursively descends `DefineSprite` timelines and records the owning sprite ID and frame index for each action stream.

## Core runtime deduplication

The three verified original core SWFs contain a large repeated package runtime:

| SWF | Package classes | Poptropica classes | Recovered class methods | Decoded AVM1 actions |
| --- | ---: | ---: | ---: | ---: |
| `framework.swf` | 159 | 115 | 1,142 | 75,664 |
| `gameplay.swf` | 167 | 107 | 1,276 | 102,642 |
| `char.swf` | 152 | 101 | 1,081 | 136,281 |

There are **140 package classes common to all three files**. Hashing the exact raw `DoInitAction` byte streams proves that **all 140/140 are byte-identical in all three SWFs**.

Pairwise:

- `framework.swf` ↔ `gameplay.swf`: 141 shared classes, 141 byte-identical.
- `framework.swf` ↔ `char.swf`: 140 shared classes, 140 byte-identical.
- `gameplay.swf` ↔ `char.swf`: 147 shared classes, 147 byte-identical.

This establishes that the AS2 client embeds a common compiled library repeatedly. The reconstruction should therefore produce one canonical shared runtime plus file-specific entry/view/timeline code rather than independently rewriting duplicate class bodies.

### Framework-specific Poptropica classes

```text
com.poptropica.Framework
com.poptropica.components.Advertisement
com.poptropica.components.frameworkLoading.FrameworkLoaderDisplay
com.poptropica.components.frameworkLoading.LoadingGrowth
com.poptropica.controllers.commands.StartUpCommand
com.poptropica.util.Prototype
com.poptropica.util.SectionFactory
com.poptropica.views.AdAutoCardView
com.poptropica.views.AdBillboardView
com.poptropica.views.AdLogOutView
com.poptropica.views.AdMainStreetView
com.poptropica.views.AdWrapperView
com.poptropica.views.AnimTopView
com.poptropica.views.DebuggerView
com.poptropica.views.GameplayLoaderView
com.poptropica.views.MainView
```

### Gameplay-specific Poptropica classes

```text
com.poptropica.sections.friendsHub.FriendsViewCounter
com.poptropica.util.CursorViewChanger
com.poptropica.util.PopCompanionProxy
com.poptropica.views.GameplayView
com.poptropica.views.home.welcomeBack.SaveGamePopup
```

`char.swf` adds no unique `com.poptropica.*` package class. Its important unique behavior is predominantly timeline/root-script character runtime rather than a separate package library.

## Central recovered classes

The compiler pattern is regular: each class `DoInitAction` maps to its `__Packages.<class>` export, and prototype/static function assignments can be recovered from the immediately preceding member-name push.

Examples:

- `com.poptropica.controllers.PopController` — 68 recovered class methods.
- `com.poptropica.models.PopModel` — 118 recovered class methods.
- `com.poptropica.models.PopModelConst` — 33 recovered class methods/accessors.
- `com.poptropica.models.LSOManager` — 11 recovered methods.
- `com.poptropica.models.vo.IslandVO` — 11 recovered methods/accessors.

Selected exact `PopController` method names already recovered:

```text
getInstance
initProfileData
onProfileAlbumSelected
onProfileBadgeSetSelected
onProfilePrivacySelected
onProfileStatusSelected
onProfileAlbumPageDataLoaded
onProfileBadgeSetDataLoaded
onStatusSet
onPrivacySet
markClipsViewed
initDailyPopGameDetailsPageData
initDailyPopGameIndexPageData
initDailyPopChallengesQuizTypesData
initDailyPopChallengesOfTheDayData
initDailyPopChallengesGetQuizes
sendQuizResult
initUserChallengesResult
sendUserChallengeResult
initUserItemsRatingData
initAgrigateItemsRatingData
userRateItem
```

The inherited constant-pool fix now lets method bodies resolve concrete class/member names. For example, `PopController.initProfileData()` constructs `StatusProxy`, `PrivacyProxy`, and `AlbumsProxy`, then calls each proxy's `loadData` with its corresponding callback.

## Character runtime contract

The root/timeline code in `char.swf` exposes `createNPC` with this original parameter list:

```text
createNPC(
    mLeft, mRight, mUp, mDown,
    type, gend, norm,
    skinCol, hairCol, eyesF, mouthF, marksF, facialF,
    hairF, shirtF, pantsF, packF, itemF, overshirtF, overpantsF
)
```

Other recovered root functions include `createBackPlayer` and avatar/player movement functions such as `jump`, `horMove`, `verMove`, `roll`, `climb`, `climbDown`, `targetControl`, `mouseControl`, and `playerMovement`.

## Early Poptropica: sceneCity2

The AS2 configuration names `City2` as Early Poptropica's entry scene.

Verified scene artifact:

- path: `scenes/islandEarly/sceneCity2.swf`
- SHA-256: `abed7786d57dbff6f8d0ebecbc87bcf412b05475974f5a925f4b367e1f679b02`
- SWF v8, CWS/zlib
- one root frame
- 75 nested `DefineSprite` timelines
- 1,032 recursive SWF tags
- 19 `DoAction` streams
- 927 decoded AVM1 actions
- 0 `DoInitAction` package-class streams

That confirms the scene is principally timeline/data behavior layered on the common engine rather than carrying another copy of the package runtime.

Exported linkage symbols:

```text
TorchFlame
Dust
Drip
_item3
_char
ExitClick
PlatformHit
```

### Root scene state

The scene initialization script sets:

```text
baseGround = 1482
gravity    = 1.5
leftLimit  = 0
rightLimit = 3150
upLimit    = 0
downLimit  = 1320
roomName   = "Main Street"
roomNo     = 4
hasItems   = false
```

It then invokes `bitmapBackground()` and `_root.loadSceneChars(4)`.

### Recovered scene functions

The principal scene sprite defines:

```text
adPrep()
init()
bitmapBackground()
initChars()
```

High-confidence behavioral reconstruction:

```text
adPrep():
    i = 1
    while i <= 7:
        this["h" + i]._visible = false
        this["h" + i].id = undefined
        i += 1
    bgVector.nextFrame()
    bitmapBackground()

init():
    char.avatar.hideObtainedItems()
    _root.checkNPCFriend(char4)

bitmapBackground():
    bgVector._visible = true
    bdVector._visible = true
    _root.makeBackground()
    _root.makeBackdrop()

initChars():
    char.createBackPlayer()
    char.avatar.nextFrame()

    char1.createNPC(200, 200, 0, 0, "random", undefined, "both")
    char1.avatar.nextFrame()

    char2.createNPC(0, 300, 0, 0, "random", undefined, "both")
    char2.avatar.nextFrame()

    char3.createNPC(300, 200, 0, 0, "random", undefined, "both")
    char3.avatar.nextFrame()

    _root.blankNPC(char4)
    _root.nextFrame()
```

The `createNPC` argument order is recovered from AVM1's stack calling convention and cross-checked against the exact `char.swf` `createNPC` parameter list above.

Additional scene timeline behaviors include dust/drip effects, exit click handling, platform/wall/climb collision markers, pointer/travel-map UI behavior, and animated movement loops.

## Next reverse frontier

1. recover static call edges from each method/function body;
2. reconstruct inheritance edges from `ActionExtends`;
3. decode `loadSceneChars`, `checkNPCFriend`, `makeBackground`, `makeBackdrop`, and `blankNPC` into source-level behavior;
4. enumerate every Early Poptropica scene and build the scene-transition graph;
5. map island item IDs and completion flags;
6. move from bytecode census to emitted reconstructed AS2/typed pseudocode per class and scene;
7. store class/method/scene/function edges in `uregraph`.
