# AS2 shared scene runtime

This note reconstructs the reusable gameplay functions called by AS2 island scene SWFs. The source is the original preserved `gameplay.swf`, decoded as AVM1 with inherited constant pools and nested function bodies.

## loadSceneChars(char_cnt)

Recovered signature:

```text
loadSceneChars(char_cnt)
```

High-confidence behavior:

```text
numChars = char_cnt + 1
Chars = new Array()

Chars.push(camera.scene.char)

listener = {
    onLoadError(mc, errCode, httpStatus):
        trace("fr1 loadSceneChars: err " + errCode + " loading " + mc)

    onLoadStart(mc):
        ...

    onLoadProgress(mc, bytesLoaded, bytesTotal):
        percent = Math.round(100 * bytesLoaded / bytesTotal)

    onLoadComplete(mc, httpStatus):
        ...

    onLoadInit():
        ...
}

loader = new MovieClipLoader()
loader.addListener(listener)

loader.loadClip("char.swf", camera.scene.char)

i = 1
while i < numChars:
    mc = camera.scene["char" + i]
    Chars.push(mc)

    if mc.isCreature:
        loader.loadClip("creature.swf", mc)
    else:
        loader.loadClip("char.swf", mc)

    i += 1

createEmptyMovieClip("loadCheck", getNextHighestDepth())

loadCheck.onEnterFrame = function():
    i = 0
    while i < Chars.length:
        if Chars[i].loadingFinished:
            Chars[i] = undefined
            numChars -= 1
        i += 1

    if numChars == 0:
        delete this.onEnterFrame
        camera.scene.initChars()
        this.removeMovieClip()
```

This establishes the normal AS2 scene-character lifecycle:

```text
scene loaded
  -> loadSceneChars(N)
  -> load player char.swf
  -> load char1..charN as char.swf or creature.swf
  -> wait for each loadingFinished latch
  -> scene.initChars()
```

That contract is reusable across islands.

## blankNPC(npc)

Recovered signature:

```text
blankNPC(npc)
```

It creates a deliberately blank/default NPC through the common character runtime and then advances the avatar one frame:

```text
npc.createNPC(
    0, 0, 0, 0,
    "specific",
    1,
    undefined,
    0, 0,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
)
npc.avatar.nextFrame()
```

The parameter order is cross-checked against the exact 20-parameter `char.swf` `createNPC` definition.

## makeBackground(source_mc, base, bg, rightLim, downLim)

Recovered defaults:

```text
if base      is falsy: base      = camera.scene
if source_mc is falsy: source_mc = base.bgVector
if bg        is falsy: bg        = base.bg
if rightLim  is falsy: rightLim  = base.rightLimit
if downLim   is falsy: downLim   = base.downLimit
```

Then:

```text
makeBitmap(
    source_mc,
    base,
    bg,
    rightLim,
    downLim,
    true,
    0x139FFE
)
```

This explains why scenes such as Early Poptropica `City2` can simply call `_root.makeBackground()`: the shared runtime resolves all scene-local defaults.

## makeBackdrop(source_mc, base, bd, rightLim, downLim)

Recovered defaults:

```text
if base      is falsy: base      = camera.scene
if source_mc is falsy: source_mc = base.bdVector
if bd        is falsy: bd        = base.bd
if rightLim  is falsy: rightLim  = base.rightLimit
if downLim   is falsy: downLim   = base.downLimit
```

It additionally reads `base.bdScale`, then calls:

```text
makeBitmap(
    source_mc,
    base,
    bd,
    rightLim,
    downLim,
    false,
    0xFF139FFE,
    base.bdScale
)
```

## checkNPCFriend(npc)

Recovered signature:

```text
checkNPCFriend(npc)
```

The function asks the shared Poptropica model for the current NPC-friend campaign, using `AdCampaignType.NPC_FRIEND` and the current island.

Behavioral reconstruction:

```text
campaign = PopModel.getInstance().getCampaignInfo(
    AdCampaignType.NPC_FRIEND,
    _root.island
)

if this._url.substr(0, 4) == "file":
    campaignName = "TestCampaign"
    file = "framework/npcfriends/xml/CosmoeSetup.xml"
else if campaign == undefined:
    trace("npc friend: None in CMS")
    npc._visible = false
    return undefined
else:
    campaignName = campaign.campaign_name
    file = "framework/npcfriends/xml/" + campaign.__get__campaign_file1()

npcFriend = npc
npcFriend.npcxml = new XML()
npcFriend.npcxml.ignoreWhite = true
npcFriend.npcxml.load(file)
npcFriend.npcxml.onData = gotNPCXML
npcFriend.campaignName = campaignName
```

This shows that the extra NPC slot used by scenes like `City2` is not an ordinary island NPC. It is a campaign-driven NPC-friend slot whose appearance/data is loaded from XML, with a hard-coded local test fallback.

## Immediate implications for island reversing

An AS2 scene does not need to contain character loading, bitmap background construction, or NPC-friend implementation itself. A typical scene only supplies:

- room bounds and gravity;
- room name / numeric room ID;
- item-presence flag;
- character placeholders `char`, `char1...`;
- `initChars()` behavior and NPC spawn parameters;
- scene-specific collision, exits, effects, puzzle state, and interactions.

The common gameplay runtime supplies the heavy reusable machinery.

This is the basis for automatically converting every island scene into a source-neutral scene model rather than manually recreating each SWF.
