# AS2 corpus initial census

Verified from the user's preserved Flashpoint AS2 corpus on 2026-10-06.

## Corpus identity

Top-level package folder:

```text
83e1b5e7-4282-4bbd-868e-dcfa965e4abf/
  content/
    www.poptropica.com/
```

The package contains the expected classic-site layout, including:

- `scenes/`
- `items/`
- `avatarParts/`
- `brain/`
- `framework/`
- `games/`
- `popups/`
- `externalAssets/`
- `images/`
- `flashpoint/`

Core client SWFs are present at the site root, including `framework.swf`, `gameplay.swf`, `char.swf`, `creature.swf`, `avatar_head.swf`, `avatar_body.swf`, and others.

## Preservation modifications vs original evidence

The `flashpoint/` directory is especially valuable because it explicitly separates preservation work:

```text
flashpoint/
  customSource/     # Flash Professional source used for Flashpoint helper/patch SWFs
  originalFiles/    # original versions of files later edited by the curation
  replacedAssets/   # visual before/after evidence for selected patched assets
  changes.txt
  changesList.txt
```

The curation's own documentation states that these support directories are not loaded by Poptropica itself.

Important original core files found under `flashpoint/originalFiles/`:

| File | Preserved size | SHA-256 | SWF | Frames | DoAction | DoInitAction | DoABC |
| --- | ---: | --- | --- | ---: | ---: | ---: | ---: |
| `framework.swf` | 158,781 | `e6b7e8d6e03856a2b49d73de7ddcda042bcd1a5420310a085b3076f31d5d4c18` | v9 CWS | 8 | 1 | 161 | 0 |
| `gameplay.swf` | 392,322 | `683eaa80b02493a9ac0701db31a04edec8a96b4383f055d992a20a6a4a5678ff` | v8 CWS | 26 | 11 | 167 | 0 |
| `char.swf` | 523,650 | `bd99ebd149c25f030241c27d3185547dc06b86f546832964965e1ec1ac571b00` | v8 CWS | 8 | 8 | 152 | 0 |

These three files are definitively AVM1/ActionScript 2 evidence: they contain large numbers of `DoInitAction` records and no `DoABC` AVM2 blocks.

### Structural counts

`framework.swf`:

- 721 top-level SWF tags
- 245 `DefineSprite`
- 177 `ExportAssets`

`gameplay.swf`:

- 1,079 top-level SWF tags
- 313 `DefineSprite`
- 209 `ExportAssets`

`char.swf`:

- 945 top-level SWF tags
- 243 `DefineSprite`
- 155 `ExportAssets`

Nested sprite timelines still need recursive tag/action enumeration, so these are lower-bound structural counts.

## Recovered semantic strings from core AVM1 binaries

The original binaries expose a substantial amount of class and runtime vocabulary, including:

- `PopController`
- `PopModel`
- `IslandVO`
- `StatusVO`
- `FriendsModel`
- `SharedObject`
- `FunBrain_so`
- `AS3Embassy`
- `IslandStarted`
- `IslandFinished`
- `IslandReset`
- `INIT_SAVE_SEQUENCE`
- `AWARD_ITEMS`
- `ITEMS_CHANGE`
- `SET_SECTION_STATUS`

Observed legacy HTTP/PHP service paths include examples such as:

- `/login.php`
- `/getPrefix.php`
- `/get_campaign_list.php`
- `/add_item.php`
- `/remove_item.php`
- `/reset_island.php`
- `/started_islands.php`
- `/finished_islands.php`
- `/save_games.php`
- `/save_event.php`
- `/change_look.php`
- `/friends/add_friend.php`
- `/photos/take_photo.php`

These strings establish that substantial gameplay/account/save/inventory protocol logic is present in the client even where the original server implementation is not.

## Transition-era island configuration

The original `flashpoint/originalFiles/framework/data/config.xml` contains **63** island/episode records. It is not a pure early-era snapshot: it records the AS2 shell during the AS2→AS3 transition.

Thirty entries use:

```xml
<islandMain>GlobalAS3Embassy</islandMain>
```

which is consistent with the client strings showing an `AS3Embassy` compatibility/handoff system.

The Flashpoint curation's active `framework/data/config.xml` contains **38** records. Its documented purpose is to restore available AS2 islands and remove AS3-exclusive entries.

Exact restored entry-point changes include:

| Logical island | Original transition config | Active AS2 curation |
| --- | --- | --- |
| 24 Carrot | `GlobalAS3Embassy` | `CarrotMain` |
| Mythology | `GlobalAS3Embassy` | `MythMain` |
| Shrink Ray | `GlobalAS3Embassy` | `ShrinkMain` |
| Time Tangled | `GlobalAS3Embassy` | `Present` |
| Poptropolis Games | `Poptropolis / GlobalAS3Embassy` | `Tribal / TribalMain` |

The active curation removes 26 later/AS3-oriented records and adds the AS2 `Tribal` identity for Poptropolis.

## Flashpoint patch boundary

The curation documents explicit edits to core and island files. Examples include:

- `framework.swf` — friends-page bitmap-loading bug fix.
- `gameplay.swf` — vendor-cart cleanup, missing-scene fallback, save-button hiding, preload/common-room fixes.
- `char.swf` — climbing and multiplayer-related fixes.
- `framework/data/config.xml` — restoration of AS2 island routes and removal of AS3-only content.
- individual island scene SWFs and item/pop-up SWFs — targeted bugfixes.

Therefore the reverse will use this precedence:

```text
flashpoint/originalFiles/<path>   -> canonical original evidence when present
www.poptropica.com/<path>        -> preserved playable curation copy
flashpoint/changes*.txt           -> patch provenance
flashpoint/customSource/*         -> Flashpoint-authored support/patch source
```

For files with no `originalFiles` counterpart, the curation copy remains evidence but must carry a preservation-patch provenance state until proven byte-identical to an official copy.

## Immediate reverse frontier

1. recursively parse nested `DefineSprite` timelines;
2. decode all AVM1 action records and constant pools;
3. recover per-`DoInitAction` class/symbol ownership;
4. reconstruct CFGs and call/reference edges;
5. decode `ExportAssets` names and linkage relationships;
6. map legacy PHP endpoints and callsites;
7. ingest island scene SWFs beginning with Early Poptropica and 24 Carrot;
8. reconstruct save/SharedObject schema and island-state transitions;
9. model `AS3Embassy` as the exact AS2→AS3 compatibility boundary.
