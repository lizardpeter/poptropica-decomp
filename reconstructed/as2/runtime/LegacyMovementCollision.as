// Reconstructed from the legacy AVM1 runtime embedded in
// scenes/islandEarly/sceneBalance.swf.
//
// This file captures the older per-scene movement/collision engine. Poptropica
// Towers (sceneCity.swf) contains a closely related but newer variant with
// additional diving/gravity-offset and collision behavior.
//
// Semantic reconstruction: control flow, numeric constants, dispatch names and
// state mutations are recovered from AVM1. Original source formatting is not.

var currentHit:MovieClip = null;
var currentSpecialHit:MovieClip = null;
var currentWallHit:MovieClip = null;
var currentObjectHit:MovieClip = null;
var currentExitHit:MovieClip = null;

function movement():Void {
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

function shouldRunHitTests():Boolean {
    return (
        (
            _parent.pausedGame == false &&
            (
                Math.abs(speed) > 0 ||
                Math.abs(vSpeed) > 0 ||
                Math.abs(currentHit.speed) > 0
            )
        ) ||
        (
            isPlayer &&
            _parent.useMouse == true
        ) ||
        init
    );
}

function hitTests():Void {
    if (!shouldRunHitTests()) {
        return;
    }

    // AVM1 Enumerate2 iterates the scene/container's placed clips.
    for (var key:String in _parent) {
        var hitClip:MovieClip = _parent[key];

        if (hitClip.id != "hit" || hitClip == this) {
            continue;
        }

        // These collision types perform their own shape/clip tests rather than
        // using the generic coordinate point test below.
        switch (hitClip.funcName) {
            case "ceilingHit":
                ceilingHit(hitClip);
                continue;

            case "enemyHit":
                enemyHit(
                    hitClip,
                    hitClip.hitSpin,
                    hitClip.hitVSpeed,
                    hitClip.hitSpeed,
                    hitClip.comicSound
                );
                continue;

            case "itemHit":
                itemHit(hitClip);
                continue;

            case "objectHit":
                objectHit(hitClip);
                continue;

            case "springLineHit":
                springLineHit(
                    hitClip,
                    hitClip.radius,
                    hitClip.lineColor
                );
                continue;

            case "wallHit":
                wallHit(hitClip);
                continue;
        }

        var inside:Boolean = hitClip.hitTest(
            this.coordinates.x,
            this.coordinates.y,
            true
        );

        if (inside) {
            switch (hitClip.funcName) {
                case "climbHit":
                    climbHit(hitClip);
                    break;
                case "climbTopHit":
                    climbTopHit(hitClip);
                    break;
                case "cloudHit":
                    cloudHit(hitClip, hitClip.friction);
                    break;
                case "exitHit":
                    exitHit(hitClip);
                    break;
                case "floatHit":
                    floatHit(hitClip);
                    break;
                case "groundHit":
                    groundHit(hitClip, hitClip.friction);
                    break;
                case "platformHit":
                    platformHit(hitClip, hitClip.friction);
                    break;
                case "platformMovingHit":
                    // The old dispatcher deliberately routes this through the
                    // ordinary platform handler while the clip itself carries
                    // moving-platform state.
                    platformHit(hitClip, hitClip.friction);
                    break;
                case "riverHit":
                    riverHit(hitClip);
                    break;
                case "splashHit":
                    splashHit(hitClip, hitClip.offset, hitClip.num);
                    break;
                case "springHit":
                    springHit(hitClip, hitClip.vSpeed);
                    break;
                case "swimHit":
                    swimHit(hitClip);
                    break;
                case "teleportHit":
                    teleportHit(
                        hitClip,
                        hitClip.xPos,
                        hitClip.yPos
                    );
                    break;
                case "wallAngleHit":
                    wallAngleHit(hitClip);
                    break;
                case "windColumnHit":
                    windColumnHit(hitClip);
                    break;
            }
            continue;
        }

        if (currentHit == hitClip) {
            switch (hitClip.funcName) {
                case "cloudHit":
                    cloudOff();
                    break;
                case "groundHit":
                case "platformHit":
                    platformOff();
                    break;
                case "platformMovingHit":
                    platformMovingOff(hitClip);
                    break;
                case "platformTurningHit":
                case "swimHit":
                    platformOff();
                    break;
            }
            continue;
        }

        if (currentSpecialHit == hitClip) {
            switch (hitClip.funcName) {
                case "climbHit":
                    climbOff();
                    break;
                case "cloudHit":
                    cloudOff();
                    break;
                case "floatHit":
                case "riverHit":
                case "windColumnHit":
                    floatOff();
                    break;
                case "splashHit":
                    currentSpecialHit = null;
                    break;
                case "springLineHit":
                    springLineOff();
                    break;
            }
        }
    }
}

function groundHit(
    hitClip:MovieClip,
    friction:Number
):Void {
    if (vSpeed >= 0) {
        currentHit = hitClip;
        this.drag = friction;
    }
}

function platformHit(
    hitClip:MovieClip,
    friction:Number
):Void {
    if (vSpeed >= 0 && !dropping) {
        currentHit = hitClip;

        if (!targetPlayer.engaged) {
            this.drag = friction;
        }

        this.swimming = false;
    }
}

function platformOff():Void {
    currentHit = null;
    this.ground = _parent.baseGround;
    this.swimming = false;
}

function platformMovingOff(hitClip:MovieClip):Void {
    currentHit = null;
    this.speed += hitClip.speed;
    this.ground = _parent.baseGround;
}

function climbHit(hitClip:MovieClip):Void {
    if (
        hurting ||
        dontClimb ||
        rolling ||
        jumping ||
        upIsDown ||
        downIsDown ||
        hitClip._rotation != 0
    ) {
        return;
    }

    climbBase = !hitClip.base;
    currentSpecialHit = hitClip;
    canClimb = true;

    hitClip.climbX =
        hitClip._x -
        (this._y - hitClip._y) *
        Math.tan(hitClip._rotation * Math.PI / 180);

    avatar._rotation =
        charScale / this._xscale *
        hitClip._rotation;

    if (
        !(upIsDown || downIsDown) &&
        hitClip._rotation == 0
    ) {
        this._x +=
            (hitClip.climbX - this._x) / 4;
    }

    if (jumping && climbBase == false) {
        this.climb();
        this._x = hitClip.climbX;
    }

    if (rolling) {
        this.climbDown();
        this._x = hitClip.climbX;
    }
}

function climbOff():Void {
    currentSpecialHit = null;
    canClimb = false;
    climbing = false;

    if (
        charState == "climb" ||
        charState == "climbDown"
    ) {
        charState = null;
    }
}

function swimHit(hitClip:MovieClip):Void {
    if (currentHit != hitClip) {
        splash(2, 40, 30);
        currentHit = hitClip;
    }

    swimming = true;
    drag = baseDrag;
}

function teleportHit(
    hitClip:MovieClip,
    xPos:Number,
    yPos:Number
):Void {
    this._x = xPos;
    this._y = yPos;
    this.speed = 0;
    this.vSpeed = 1;
    this.airControl = false;
}

function springHit(
    hitClip:MovieClip,
    bounce:Number
):Void {
    if (vSpeed >= 0) {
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

        vSpeed = bounce;
        hitClip.bounceFunction();
    }
}

function windColumnHit(hitClip:MovieClip):Void {
    currentSpecialHit = hitClip;
    ground = _parent.baseGround;
    jumping = true;

    if (charState != "jump") {
        charState = "jump";

        if (Math.abs(spin) > 0) {
            avatar.gotoAndStop("spinning");
        } else {
            avatar.gotoAndPlay("falling");
        }
    }

    if (currentHit == null) {
        vSpeed = -10;
    }

    vAccel =
        (_parent.gravity - 3) +
        (
            (hitClip._y - this._y) /
            hitClip._height
        ) * 3;
}

function floatHit(hitClip:MovieClip):Void {
    currentSpecialHit = hitClip;
    ground = _parent.baseGround;
    jumping = true;

    if (charState != "jump") {
        charState = "jump";

        if (Math.abs(spin) > 0) {
            avatar.gotoAndStop("spinning");
        } else {
            avatar.gotoAndPlay("falling");
        }
    }

    vAccel =
        _parent.gravity -
        (
            hitClip._height -
            (hitClip._y - this._y)
        ) / 200 -
        vSpeed / 40;
}

function floatOff():Void {
    currentSpecialHit = null;
    vAccel = _parent.gravity;
    ground = _parent.baseGround;
}

function exitHit(hitClip:MovieClip):Void {
    if (currentExitHit != hitClip) {
        currentExitHit = hitClip;
        exitRoom(hitClip);
    }
}
