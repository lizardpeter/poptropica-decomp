// Reconstructed from preserved AVM1 bytecode in sceneCity.swf.
// Canonical V2 overrides for the older LegacyMovementCollision runtime.
//
// sceneCity.swf embeds this runtime twice (sprites 107 and 110); the two copies
// are byte-identical for these functions. This file represents one canonical
// semantic implementation. Unchanged helpers are inherited from V1.

function movement():Void {
    vAccel = _parent.gravity + gravityOffset;

    if (diving) {
        diveWait += 1;
        speed *= 0.9;
        vSpeed *= 0.9;
    }

    if (_parent.pausedGame != false) {
        return;
    }

    if (currentHit != null) {
        var radians:Number =
            currentHit._rotation * Math.PI / 180;

        ground =
            currentHit._y +
            (this._x - currentHit._x) * Math.tan(radians);

        this._x += speed * Math.cos(radians);

        if (Math.abs(currentHit.speed) > 0) {
            this._x += currentHit.speed;
            groundClip.speed = speed + currentHit.speed;
        } else {
            groundClip.speed = speed;
        }

        this._rotation +=
            (currentHit._rotation - this._rotation) / 4;
    } else {
        this._x += speed;
        groundClip.speed = speed;
    }

    if (this._y + vSpeed < ground - 15) {
        if (vSpeed + vAccel < 30) {
            vSpeed += vAccel;
        }
        this._y += vSpeed;
    } else {
        this._y = ground;
        vSpeed = 0;
        speed *= drag;

        if (showDust && Math.abs(speed) > 2) {
            dust();
        }
    }

    if (Math.abs(speed) < 0.1) {
        speed = 0;
    }

    var playerRadians:Number =
        this._rotation * Math.PI / 180;
    var groundRadius:Number = this.hit._height + 2;

    groundClip._x =
        this._x +
        groundRadius * Math.sin(playerRadians);
    groundClip._y =
        this._y -
        groundRadius * Math.cos(playerRadians);
    groundClip._rotation = this._rotation;
}

function ceilingHit(hitClip:MovieClip):Void {
    if (vSpeed >= 0) {
        return;
    }

    if (Math.abs(hitClip._rotation) > 0) {
        if (hitClip.hitTest(
            coordinates.x,
            coordinates.y - 90,
            true
        )) {
            vSpeed = 5;
            thud();
        }
        return;
    }

    if (hitClip.hitTest(this.hit)) {
        vSpeed = 5;
        thud();
    }
}

function platformHit(
    hitClip:MovieClip,
    friction:Number
):Void {
    var descending:Boolean = vSpeed >= 0;
    var diveContact:Boolean =
        vSpeed > -1 && diving;

    if (!(descending || diveContact) || dropping) {
        return;
    }

    currentHit = hitClip;

    if (!targetPlayer.engaged) {
        drag = friction;
    }

    swimming = false;
}

function springHit(
    hitClip:MovieClip,
    bounce:Number
):Void {
    if (vSpeed < 0) {
        return;
    }

    ground = _parent.baseGround;
    jumping = true;
    charState = "jump";

    if (Math.abs(spin) > 0) {
        avatar.gotoAndStop("spinning");
    } else {
        avatar.gotoAndPlay("falling");
    }

    this._y =
        hitClip._y +
        (this._x - hitClip._x) *
        Math.tan(hitClip._rotation * Math.PI / 180);

    if (hitClip._rotation == 0) {
        vSpeed = bounce;
    } else {
        airControl = false;

        hitClip.radians =
            Math.PI * hitClip._rotation / 180 +
            Math.PI / 2;

        vSpeed =
            bounce * Math.sin(hitClip.radians);
        speed =
            bounce * Math.cos(hitClip.radians);
    }

    hitClip.bounceFunction();
}

function diveHit(hitClip:MovieClip):Void {
    if (currentSpecialHit == hitClip) {
        return;
    }

    hitClip.doHit(this);
    splash(40, 30);

    currentSpecialHit = hitClip;

    diveWait = 0;
    diving = true;

    if (buoyancy == undefined) {
        buoyancy = 0;
    }

    gravityOffset = buoyancy;
    vSpeed *= 0.2;

    if (!currentHit) {
        avatar.gotoAndStop("spinning");
        avatar.head.eyes.gotoAndStop("closed");
        avatar.head.mouth.gotoAndPlay("ooh");
    }
}

function diveOff():Void {
    // Retail requires a short dwell time before leaving the dive state.
    if (diveWait == undefined || diveWait < 10) {
        return;
    }

    currentSpecialHit = null;
    diving = false;
    gravityOffset = 0;

    splash(20, 30);

    if (upIsDown) {
        vSpeed = -12;
    }

    if (!currentHit) {
        avatar.gotoAndPlay("falling");
        avatar._rotation = 0;
    }
}

function itemHit(hitClip:MovieClip):Void {
    if (!_parent.sceneIsVisible) {
        return;
    }

    if (!hitClip.hit.hitTest(this.hit)) {
        return;
    }

    if (this.npc || this.isChar) {
        return;
    }

    speed = 0;
    vSpeed = 0;

    var item:Number = hitClip.item;

    avatar.getItem(item);

    _parent.pickedItem = item;
    _parent.popup("getcard.swf");

    if (hitClip.getItemFunction != undefined) {
        hitClip.getItemFunction();
    }

    if (item == 5) {
        avatar.packFrame = "jet";
        avatar.setParts();
        avatar.savePartsToSO();
    }

    hitClip._visible = false;
    hitClip.id = undefined;
    hitClip.removeMovieClip();
}

// V2 generic shape tests apply optional per-hit-clip offsets.
// The ordinary dispatcher from V1 remains otherwise structurally compatible.
function pointHitsClip(hitClip:MovieClip):Boolean {
    if (hitClip.xHitOffset == undefined) {
        hitClip.xHitOffset = 0;
    }
    if (hitClip.yHitOffset == undefined) {
        hitClip.yHitOffset = 0;
    }

    return hitClip.hitTest(
        coordinates.x + hitClip.xHitOffset,
        coordinates.y + hitClip.yHitOffset,
        true
    );
}

// V2 wallAngleHit adds an explicit actor escape hatch.
// The remainder of the function retains the V1 slanted-wall geometry while
// adding jumping/mouse-control displacement corrections.
function wallAngleHitEnabled():Boolean {
    return !ignoreWalls;
}
