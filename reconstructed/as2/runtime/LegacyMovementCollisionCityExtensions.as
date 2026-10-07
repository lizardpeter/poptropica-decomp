// Reconstructed AVM1 deltas from sceneCity.swf relative to the older
// LegacyMovementCollision.as runtime found in sceneBalance.swf.
//
// These are semantic overrides/extensions, not guessed modern behavior.

function movementCityVariant():Void {
    // Towers recomputes vertical acceleration every frame from scene gravity
    // plus a runtime offset used by diving/liquid volumes.
    vAccel = _parent.gravity + gravityOffset;

    if (diving) {
        diveWait += 1;
        speed *= 0.9;
        vSpeed *= 0.9;
    }

    // Remaining movement body is the LegacyMovementCollision movement()
    // implementation: moving-surface slope following, gravity integration,
    // drag/dust, ground snapping and groundClip alignment.
    movementLegacyCore();
}

function applyCityHitDefaults(hitClip:MovieClip):Void {
    if (hitClip.xHitOffset == undefined) {
        hitClip.xHitOffset = 0;
    }
    if (hitClip.yHitOffset == undefined) {
        hitClip.yHitOffset = 0;
    }
}

function cityPointHitTest(hitClip:MovieClip):Boolean {
    applyCityHitDefaults(hitClip);

    return hitClip.hitTest(
        coordinates.x + hitClip.xHitOffset,
        coordinates.y + hitClip.yHitOffset,
        true
    );
}

// sceneCity's hitTests() adds "diveHit" to the generic point-test dispatch.
// When the actor leaves the same currentSpecialHit, it calls diveOff().
function dispatchCitySpecialHit(hitClip:MovieClip):Void {
    if (hitClip.funcName == "diveHit") {
        diveHit(hitClip);
    }
}

function dispatchCitySpecialOff(hitClip:MovieClip):Void {
    if (hitClip.funcName == "diveHit") {
        diveOff();
    }
}

function diveHit(hitClip:MovieClip):Void {
    if (currentSpecialHit == hitClip) {
        return;
    }

    hitClip.doHit(this);
    splash(2, 40, 30);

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
    // A brief grace period prevents instant leave/re-enter flicker.
    if (diveWait != undefined && diveWait < 10) {
        return;
    }

    currentSpecialHit = null;
    diving = false;
    gravityOffset = 0;

    splash(2, 20, 30);

    if (upIsDown) {
        vSpeed = -12;
    }

    if (!currentHit) {
        avatar.gotoAndPlay("falling");
        avatar._rotation = 0;
    }
}

function ceilingHitCityVariant(hitClip:MovieClip):Void {
    if (vSpeed >= 0) {
        return;
    }

    if (Math.abs(hitClip._rotation) > 0) {
        if (
            hitClip.hitTest(
                coordinates.x,
                coordinates.y - 90,
                true
            )
        ) {
            vSpeed = 5;
            thud();
        }
        return;
    }

    if (this.hit.hitTest(hitClip)) {
        vSpeed = 5;
        thud();
    }
}

function platformHitCityVariant(
    hitClip:MovieClip,
    friction:Number
):Void {
    // Compared with the older runtime, diving may land while moving slightly
    // upward (-1 < vSpeed < 0).
    var verticalAdmission:Boolean =
        vSpeed >= 0 ||
        (
            vSpeed > -1 &&
            diving
        );

    if (verticalAdmission && !dropping) {
        currentHit = hitClip;

        if (!targetPlayer.engaged) {
            drag = friction;
        }

        swimming = false;
    }
}

function springHitCityVariant(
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
