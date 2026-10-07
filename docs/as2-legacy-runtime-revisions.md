# AS2 legacy runtime revisions

The preserved Early Poptropica corpus contains at least two distinct revisions of the
older per-scene movement/collision runtime.

## V1 — Storage Cavern

Primary evidence:

```text
scenes/islandEarly/sceneBalance.swf
```

The core runtime is attached to sprite 140.

Selected recovered function sizes:

| Function | V1 bytes |
| --- | ---: |
| movement | 873 |
| hitTests | 1,678 |
| ceilingHit | 85 |
| platformHit | 94 |
| springHit | 261 |
| wallAngleHit | 469 |
| wallHit | 593 |
| itemHit | 243 |

V1 does not define `diveHit`, `diveOff`, `splash`, or `doDrip`.

## V2 — Poptropica Towers

Primary evidence:

```text
scenes/islandEarly/sceneCity.swf
```

The runtime appears twice, on sprites 107 and 110.

The two copies are **byte-identical function-for-function**, including:

- `movement`
- `hitTests`
- `loadScene`
- `loadSceneInternal`
- `exitRoom`
- `exitRoomInternal`
- `checkStatusBeforeLoad`
- `doNewSceneLoad`
- `itemHit`
- `diveHit`
- `diveOff`
- `wallAngleHit`

The reconstruction therefore keeps one canonical V2 implementation rather than two
copies.

Selected V2 sizes:

| Function | V2 bytes | Change |
| --- | ---: | --- |
| movement | 957 | +84 |
| hitTests | 1,834 | +156 |
| ceilingHit | 219 | +134 |
| platformHit | 134 | +40 |
| springHit | 414 | +153 |
| wallAngleHit | 600 | +131 |
| wallHit | 602 | +9 |
| itemHit | 325 | +82 |
| diveHit | 282 | new |
| diveOff | 189 | new |
| splash | 502 | new |
| doDrip | 147 | new |

## V2 movement additions

V2 begins each movement update with:

```text
vAccel = parent.gravity + gravityOffset

if diving:
    diveWait += 1
    speed *= 0.9
    vSpeed *= 0.9
```

The remainder retains the V1 slope-following, moving-platform carry, gravity,
ground-clamp, drag, dust, and ground-probe update.

This adds a per-actor gravity offset and underwater damping without replacing the
ordinary movement integrator.

## V2 hit-test offsets

Each hit clip may define:

```text
xHitOffset
yHitOffset
```

Undefined values default to zero.

The generic shape test becomes equivalent to:

```text
hitClip.hitTest(
    coordinates.x + xHitOffset,
    coordinates.y + yHitOffset,
    true
)
```

V1 tests the unshifted coordinates.

This is a general engine feature, not an island-specific exception.

## V2 rotated ceilings

V1 only tests the player's ordinary hit clip against a ceiling.

V2 handles rotated ceilings separately. While the actor is rising, if the ceiling has
nonzero rotation it tests a coordinate point approximately 90 pixels above the actor.
A hit forces:

```text
vSpeed = 5
thud()
```

Ordinary unrotated ceilings retain the V1 hit-clip test.

## V2 platform contact while diving

The V2 platform acceptance condition expands beyond simple downward motion.

The actor may acquire the platform when either:

```text
vSpeed >= 0
```

or when it is diving and its upward velocity is very small:

```text
diving && vSpeed > -1
```

The ordinary `dropping` exclusion still applies.

## V2 directional springs

For an unrotated spring, V2 retains the V1 behavior:

```text
vSpeed = bounce
```

For a rotated spring it instead disables ordinary air control and decomposes the bounce
magnitude into velocity components using the spring angle:

```text
radians = PI * rotation / 180 + PI / 2
vSpeed  = bounce * sin(radians)
speed   = bounce * cos(radians)
```

This allows sideways/angled spring launches.

## Diving subsystem

V2 adds a dedicated `diveHit(hitClip)` / `diveOff()` pair.

On entering a new dive region, `diveHit`:

- latches `currentSpecialHit`;
- invokes the region's `doHit` callback;
- produces a splash effect;
- resets `diveWait`;
- sets `diving = true`;
- defaults missing `buoyancy` to zero;
- copies buoyancy into `gravityOffset`;
- damps current vertical speed to 20%;
- if airborne, switches the avatar into the spinning/closed-eyes/"ooh" presentation.

`diveOff` refuses to exit immediately: if `diveWait` is still below 10 frames it
returns early.

After that delay it:

- clears `currentSpecialHit`;
- sets `diving = false`;
- resets `gravityOffset = 0`;
- produces the exit splash;
- applies an upward `vSpeed = -12` when the up control is held;
- restores the falling animation and zero avatar rotation while airborne.

## V2 angled-wall behavior

V2 introduces an actor-level `ignoreWalls` escape. When set, `wallAngleHit` returns
immediately.

It also accounts for jumping and mouse-control direction when pushing an actor away from
a slanted wall, rather than using only speed sign and geometry.

## V2 item pickup

The newer `itemHit` is materially more capable than V1.

V2:

- rejects collection when the **actor** is an NPC or character proxy;
- zeroes player horizontal and vertical speed on pickup;
- calls `avatar.getItem(item)`;
- records `scene.pickedItem`;
- displays `getcard.swf`;
- invokes an optional per-item `getItemFunction`;
- applies the Early Poptropica item-5 Jet Pack auto-equip special case;
- disables/removes the world pickup.

The actor guard is:

```text
this.npc || this.isChar
```

not a property check on the item clip.

## Reconstruction policy

These revisions should remain distinct evidence units:

```text
LegacyMovementCollision V1  <- sceneBalance.swf
LegacyMovementCollision V2  <- sceneCity.swf sprites 107/110
```

Modern replay may unify them behind one generic runtime with feature flags, but the
reverse-engineering graph should preserve which exact revision each scene embedded.
