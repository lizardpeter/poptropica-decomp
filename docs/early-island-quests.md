# Early Poptropica quest and persistent-state reconstruction

Status: high-confidence source-level reconstruction from original AS2 `char.swf`,
Early Poptropica scene SWFs, and item-card SWFs.

## Item identity and placement

The six classic Early Poptropica inventory items are represented directly by item IDs
1 through 6. Their scene instances are named `item1` through `item6`, and the shared
legacy `itemHit(hitClip)` routine reads `hitClip.item` as the actual inventory ID.

| ID | Recovered identity | Scene | Placement (x, y) | Role |
| ---: | --- | --- | ---: | --- |
| 1 | Water Bucket | Giant's Garden (`Garden`) | (2385, 903) | Return to settler 4 |
| 2 | Golden Egg | Dark Room (`Dark`) | (1144, 1210) | Give to Purple Giant |
| 3 | Signal Flag | Main Street (`City2`) | (1868, 245) | Return to settler 5 |
| 4 | Glow Stick | Storage Cavern (`Balance`) | (210, 203) | Illuminates Dark Room |
| 5 | Jet Pack | Aircraft Graveyard (`Graveyard`) | (2275, 845) | Equippable flight pack |
| 6 | Prized Porker | The Pit (`Pit`) | (918, 1685) | Return to settler 3 |
| 1001 | Early Poptropica Medallion | awarded in `Jamestown` | n/a | Island completion reward |

Item artifact SHA-256 values:

```text
item1.swf     a4ef33406b8168625e426a6ddf9440f44e358d6347e0d29edd6f01be27314afe
item2.swf     96e9396330d6a7245523788abc731d9190a658172a83c0b61d3ca54f63a322d0
item3.swf     419433d8e9ce1397327e923919897a77f0505be6180f7c73d6c9353bcfbcd9da
item4.swf     bac2f1a3c9d7a8244ca2d208263b9e04db76faa0dc7d9e74e2f056a027ae35e2
item5.swf     166e1923d937b10c8957b2f696051db67bd75e557665cea314a48988de936f37
item6.swf     2ec7b7ca6a4a5ebe7926989a41c71f7565e0ac1bc32751be242a54bf7cfea65d
item1001.swf  a81bbf5e9f549af7d825627cce203e626d448bb11c8c75550d680979c5b4d225
```

## Generic item pickup

The legacy `itemHit(hitClip)` routine recovers this essential behavior:

```text
if sceneIsVisible && hitClip.hit.hitTest(player.hit) && !player.npc && !player.isChar:
    player.speed  = 0
    player.vSpeed = 0

    item = hitClip.item
    player.avatar.getItem(item)
    scene.pickedItem = item
    scene.popup("getcard.swf")

    if hitClip.getItemFunction:
        hitClip.getItemFunction()

    if item == 5:
        player.avatar.packFrame = "jet"
        player.avatar.setParts()
        player.avatar.savePartsToSO()

    hitClip._visible = false
    hitClip.id = undefined
    removeMovieClip(hitClip)
```

The explicit `item == 5` branch independently proves that item 5 is the Jet Pack.

## Glow Stick / Dark Room dependency

`sceneDark.swf` calls:

```text
char.avatar.checkItem(4)
```

If item 4 is present:

- `lighted = true`
- the black overlay is hidden
- `ground1.id` is disabled
- `char.avatar.itemFrame = 2`
- avatar parts are refreshed

Without item 4:

- the black overlay remains visible
- `ground1` is active collision
- light/foreground helpers are hidden
- three rope collision IDs are disabled
- the avatar is recolored black and the mouth is hidden

This, together with the Storage Cavern NPC line "Glow sticks are the coolest!", identifies
item 4 as the Glow Stick.

## Golden Egg / Purple Giant gate

`sceneGiant.swf` begins by checking item 2:

```text
haveEgg = char.avatar.checkItem(2)
```

It separately checks the persistent event `returnEgg`.

When `returnEgg` is already complete, the giant's club and club shadow are hidden,
club collision is disabled, and the giant's interaction handlers are removed.

When the player interacts with the giant while carrying item 2, the scene uses
`givecard.swf`, animates the club away, then:

```text
char.avatar.completeEvent("returnEgg")
char.avatar.deleteItem(2)
```

This establishes item 2 as the Golden Egg and `returnEgg` as the persistent gate event
for access beyond the giant.

## Jet Pack card behavior

`item5.swf` is executable inventory-card logic, not merely artwork.

On Early Poptropica it exposes Put On / Take Off behavior. Put On performs:

```text
camera.scene.char.avatar.packFrame = "jet"
camera.scene.char.avatar.setParts()
camera.scene.char.avatar.savePartsToSO()
```

Take Off resets `packFrame = 1`, reapplies parts, and saves the avatar.

The generic item pickup code also immediately equips item 5 when collected.

## Three missing possessions

Jamestown initializes the possession flags from inventory:

```text
havePig    = char.avatar.checkItem(6)
haveBucket = char.avatar.checkItem(1)
haveFlag   = char.avatar.checkItem(3)
```

Persistent return events are:

```text
returnPig
returnBucket
returnFlag
```

### Settler 3 — Prized Porker

The NPC's `itemNum = 6`.

When `havePig` is true, completion performs:

```text
completed = true
char.avatar.completeEvent("returnPig")
char.avatar.deleteItem(6)
checkShip()
```

### Settler 4 — Water Bucket

The NPC's `itemNum = 1`.

When `haveBucket` is true:

```text
completed = true
char.avatar.completeEvent("returnBucket")
char.avatar.deleteItem(1)
checkShip()
```

### Settler 5 — Signal Flag

The NPC's `itemNum = 3`.

When `haveFlag` is true:

```text
completed = true
char.avatar.completeEvent("returnFlag")
char.avatar.deleteItem(3)
checkShip()
```

The flag NPC has two completion-text paths. If the other two possessions have not yet
been returned, the flag is acknowledged but not raised. Once all three are complete,
`checkShip()` performs the final settlement transition.

## Final settlement transition

`checkShip()` requires:

```text
settler3.completed &&
settler4.completed &&
settler5.completed
```

When true it:

- marks `settler2.completed = true`
- makes the returned flag visible and plays its animation
- makes the ship visible
- makes `settler6` visible
- activates the three ship-hit interaction markers

The final settler's dialogue says that the returned signal flag allows ships to come to
shore and offers a gold medallion.

## Medallion award

Jamestown checks item 1001 before installing the reward handler:

```text
char.avatar.checkItem(1001)
```

If the medallion is not already owned, the final settler's callback performs:

```text
item = 1001
char.avatar.getItem(item)
scene.pickedItem = item
scene.popup("congrats.swf")
```

`item1001.swf` confirms the cosmetic identity:

```text
overshirtFrame = "medalEarly"
```

and exposes Put On / Take Off behavior through the normal avatar part system.

## SharedObject persistence model

The original `char.swf` directly exposes the local persistence schema.

### Inventory

```text
FunBrain_so.data.inventory[island]
```

`getItem(item, island, onlyLocal)`:

1. defaults `island` to the current island;
2. creates `inventory` and the island array when missing;
3. pushes the item ID;
4. flushes the SharedObject;
5. mirrors acquisition through the legacy item PHP path when appropriate;
6. compares the item with `getIslandMedallionID(island)`.

If the acquired item is the island's medallion, it additionally:

```text
sendFinishedIsland(island)
FunBrain_so.data.islandCompletions[island] += 1
FunBrain_so.flush()
```

Thus awarding item 1001 is itself the canonical Early Poptropica island-completion
transition.

### Removed/consumed items

`deleteItem(item, island)` removes the item from:

```text
FunBrain_so.data.inventory[island]
```

and appends it to:

```text
FunBrain_so.data.removedItems[island]
```

then flushes. Registered-server behavior mirrors the removal through
`/remove_item.php`.

This explains why scene `hideObtainedItems()` considers both inventory and removed-item
state when deciding whether a world pickup should still exist.

### Quest events

Persistent events live at:

```text
FunBrain_so.data.completedEvents[island]
```

`completeEvent(eventName, island, callback)` first checks for duplication, pushes the
event into the island array, flushes, and mirrors it through `/save_event.php` when
server-backed state is active.

`checkEvent(eventName, island)` searches that island's completed-event array.

## Source-neutral quest graph

The currently recovered dependency chain is:

```text
Storage Cavern
  -> item 4 Glow Stick
  -> Dark Room illuminated
  -> item 2 Golden Egg
  -> Purple Giant consumes egg + completes returnEgg
  -> Giant's Garden accessible
       -> item 1 Water Bucket
       -> Aircraft Graveyard
            -> item 5 Jet Pack
            -> high Main Street item 3 Signal Flag

The Pit
  -> item 6 Prized Porker

Jamestown:
  item 6 -> returnPig    -> consumed
  item 1 -> returnBucket -> consumed
  item 3 -> returnFlag   -> consumed
        all three complete
          -> flag raised + ship arrives + final settler appears
          -> item 1001 medallion
          -> sendFinishedIsland("Early")
```

The Jet Pack is not consumed by the completion path. The Glow Stick is not consumed by
the Dark Room. The Golden Egg is consumed by the giant.

## Decoder implications

Quest-critical code appears across all of these SWF surfaces:

- ordinary `DoAction`
- nested `DefineSprite` timelines
- `PlaceObject2` ClipActions
- `PlaceObject3` ClipActions with filters
- inventory-card SWFs

A correct AS2 reverse therefore cannot stop at frame actions.

`tools/swf/as2_place_actions.py` now decodes both PlaceObject2 and PlaceObject3, including
placement matrices, clip events, and the filter-list boundary needed to reach filtered
NPC ClipActions.
