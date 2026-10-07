// Reconstructed from preserved AVM1 bytecode in scenePit.swf.
// Enemy controllers used by Early Poptropica's Pit.
//
// The hanging and walking spiders are separate timeline symbols with different
// movement models and enemy-hit responses.

function hangingSpiderChooseTarget():Void {
    targetX = startX;
    targetY =
        Math.random() * distance +
        startY;

    // The retail variable is named vx even though this term is derived from
    // vertical displacement. Preserve the compiled semantic name.
    vx =
        (targetY - this._y) / 40;
}

function hangingSpiderDrop():Void {
    if (_parent.pausedGame != false) {
        return;
    }

    if (Math.random() * 24 < 1) {
        hangingSpiderChooseTarget();
    }

    ax =
        (targetX - this._x) / 24;
    ay =
        (targetY - this._y) / 24;

    vx += ax;
    vy += ay;

    vx *= damp;
    vy *= damp;

    this._x += vx;
    this._y += vy;

    jointX = startX;
    jointY =
        (this._y + startY) / 2;

    clear();
    lineStyle(1, 0x90BA54, 100);

    moveTo(
        startX - this._x,
        startY - this._y
    );

    curveTo(
        jointX - this._x,
        jointY - this._y,
        0,
        0
    );

    for (var i:Number = 1; i <= 8; ++i) {
        var leg:MovieClip =
            this["leg" + i];

        leg._rotation =
            leg.startRotation -
            (
                12 *
                (vy / leg._y) *
                (
                    leg._x /
                    Math.abs(leg._x)
                )
            );
    }
}

function initHangingSpider():Void {
    vx = 0;
    vy = 0;
    ax = 0;
    ay = 0;

    damp = 0.8;

    startX = this._x;
    startY = this._y;

    targetX = startX;
    targetY = startY;

    jointX = startX;
    jointY = startY;

    for (var i:Number = 1; i <= 8; ++i) {
        var leg:MovieClip =
            this["leg" + i];

        leg.startRotation =
            leg._rotation;
    }

    id = "hit";
    funcName = "enemyHit";
    hitSpin = -12;
    hitVSpeed = 0;
    hitSpeed = 15;

    this.onEnterFrame =
        hangingSpiderDrop;
}

// The five placed instances set distance from their Load clip actions:
// 435, 385, 378, 340, 110.

function walkingSpiderHalt():Void {
    for (var i:Number = 1; i <= 4; ++i) {
        legsFront["leg" + i].stop();
        legsBack["leg" + i].stop();
    }
}

function walkingSpiderWalk():Void {
    for (var i:Number = 1; i <= 4; ++i) {
        legsFront[
            "leg" + i
        ].gotoAndPlay(
            i * 2
        );

        legsBack[
            "leg" + i
        ].gotoAndPlay(
            i * 2 + 2
        );
    }
}

function walkingSpiderChooseTarget():Void {
    targetX =
        Math.random() *
        (_parent.bg._width - 300) +
        200;
}

function walkingSpiderEnterFrame():Void {
    if (_parent.pausedGame != false) {
        return;
    }

    if (Math.random() * 48 < 1) {
        if (
            Math.random() < 0.5 &&
            _parent.char._x > 100
        ) {
            targetX =
                _parent.char._x;
        } else {
            walkingSpiderChooseTarget();
        }
    }

    var deltaX:Number =
        targetX - this._x;

    if (deltaX > 40) {
        accel = 4;
    } else if (deltaX < -40) {
        accel = -4;
    } else {
        accel = 0;
    }

    speed *= 0.5;

    if (
        Math.abs(speed + accel) <= 12
    ) {
        speed += accel;
    }

    if (speed > 0) {
        this._xscale =
            -xScale;
    } else if (speed < 0) {
        this._xscale =
            xScale;
    }

    this._x += speed;

    if (Math.abs(speed) > 1) {
        if (!walking) {
            walkingSpiderWalk();
            walking = true;
        }

        i += 0.5;

        head._rotation =
            2 * Math.sin(i);

        head._y =
            headY -
            2 * Math.sin(i);
    } else {
        walking = false;
        walkingSpiderHalt();
    }
}

function initWalkingSpider():Void {
    id = "hit";
    funcName = "enemyHit";

    hitSpin = -4;
    hitVSpeed = -20;
    hitSpeed = 15;

    speed = 0;
    accel = 0;
    walking = false;

    xScale = this._xscale;
    targetX = this._x;

    i = 0;
    headY = head._y;

    this.onEnterFrame =
        walkingSpiderEnterFrame;
}
