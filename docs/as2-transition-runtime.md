# AS2 scene-transition runtime

This note reconstructs the transition-era scene loader embedded in the large legacy
runtime inside `scenes/islandEarly/sceneCity.swf`.

The same file contains two copies of much of the movement/collision subsystem, including
`movement`, `hitTests`, `loadScene`, `loadSceneInternal`, `exitRoom`,
`exitRoomInternal`, and the collision handlers.

## loadScene(sceneName, xPos, yPos, islandName)

Recovered signature:

```text
loadScene(sceneName, xPos, yPos, islandName)
```

High-confidence behavior:

1. If `islandName` is undefined, use the current island.
2. If a server operation is already in flight, install a
   `gServerOperationComplete` delegate that retries this exact scene load.
3. Otherwise:
   - for a registered player, call `avatar.updateIslandData(...)` and continue through
     `loadSceneInternal` when synchronization finishes;
   - for an unregistered/local player, call `loadSceneInternal` immediately.

This is an explicit synchronization boundary between scene navigation and account state.

## loadSceneInternal(sceneName, xPos, yPos, islandName)

Recovered signature:

```text
loadSceneInternal(sceneName, xPos, yPos, islandName)
```

The function first flushes the local SharedObject and records scene-load state.

It chooses the old web transport dynamically:

- ordinary hosted runtime: `POST` to `base.php`
- local/file development forms: `GET` against `base.html`

It stores destination coordinates into the local avatar SharedObject using
scene-keyed fields:

```text
FunBrain_so.data[sceneName + "xPos"] = xPos
FunBrain_so.data[sceneName + "yPos"] = yPos
```

It then creates `loader_mc`, records:

```text
loader_mc.room   = sceneName
loader_mc.island = islandName
```

and dispatches the request either through the browser ExternalInterface path or
`getURL`.

Finally it calls:

```text
avatar.checkForNewIslandStart(sceneName, islandName)
```

so scene navigation is also where island-start state is detected.

## exitRoom(clip)

Recovered signature:

```text
exitRoom(clip)
```

`exitRoom` mirrors `loadScene`'s synchronization behavior.

It first clears the persistent `dontReturn` latch when necessary, then:

- waits for any active server operation to finish;
- updates island data for registered players before leaving;
- calls `exitRoomInternal` directly for local/unregistered state;
- otherwise installs a `gServerOperationComplete` delegate and resumes later.

## checkStatusBeforeLoad(method, url, room, island)

This is another account-state boundary.

For a registered player it obtains the singleton `StatusManager` and calls
`checkStatus`, passing a delegate to `doNewSceneLoad`.

For local/unregistered play it calls `doNewSceneLoad` directly.

## doNewSceneLoad(method, url, room, island)

This function contains the concrete AS2→AS3 transition split.

It creates a temporary `loader_mc`, handles the persisted `returnQuest` token, and
normalizes the requested room/island.

For the classic Pop1/AS2 path it records transition state such as:

```text
transitToken.data.nextScene
transitToken.data.nextIsland
loader_mc.room
loader_mc.island
```

and dispatches through the old `base.php` / browser bridge.

A separate branch explicitly traces:

```text
"doNewSceneLoad() loading as3 scene : ..."
```

and invokes:

```text
avatar.loadSceneAS3(...)
```

with the recovered scene/island/position/direction transition state.

This is the source-level implementation behind the configuration's
`GlobalAS3Embassy` entries: the AS2 shell did not merely redirect blindly; it retained
return position, direction, current/next island state, and status synchronization around
the handoff.

## Return-quest state

The transition runtime persists a `transitToken.data.returnQuest` object containing
fields such as:

```text
scene
island
xPos
yPos
dir
```

When the loader sees method `return`, it restores these values, clears the returnQuest
object, and flushes the token.

That is a strong candidate for the generic cross-client return contract used when an
AS2 scene hands off to another runtime or quest and later resumes.

## Reconstruction implication

The source-neutral navigation layer should not model scene changes as a single
`load(scene)` call. The recovered contract has explicit phases:

```text
request transition
  -> wait for prior server operation
  -> synchronize island state when registered
  -> persist destination/return state
  -> status check
  -> choose AS2 or AS3 loader
  -> dispatch
  -> detect new-island start
```

Offline reconstruction can collapse the network waits, but it should preserve the same
state transitions and ordering so save behavior remains compatible.
