// Reconstructed from preserved AVM1 bytecode in popups/sharkcannon.swf.
// Shark Tooth cannon minigame / Great Booga potion delivery.
//
// Quest-critical ordering is exact: firing a potion-loaded shot commits
// usedPotion and consumes item 14 immediately. Projectile collision later
// drives only this popup's Booga sickness/animation state.

var havePotion:Boolean = false;
var usedPotion:Boolean = false;

var cannonLength:Number = 207;
var force:Number = 40;
var gravity:Number = 2;
var ground:Number = 1125;
var crocGround:Number = ground - 5;
var damp:Number = 0.9;

var holdingBall:Boolean = false;
var ballCount:Number = 0;

var splashDepth:Number = 20000;
var boogaStartY:Number = booga._y;

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    // The popup advances the character timeline once more and mirrors it.
    char.nextFrame();
    char._xscale *= -1;

    nextFrame();
}

function rotateCannon():Void {
    cannon.delX =
        _xmouse - cannon._x;
    cannon.delY =
        _ymouse - cannon._y;

    radians =
        Math.atan(
            cannon.delY /
            cannon.delX
        );

    // Retail prevents aiming below the cannon horizon.
    if (cannon.delY > 0) {
        radians = 0;
    }

    if (cannon.delX < 0) {
        radians += Math.PI;
    }

    // Exact AVM1 clamp: -60 degrees through -7.5 degrees.
    if (
        radians < -Math.PI / 3 ||
        radians > Math.PI
    ) {
        radians = -Math.PI / 3;
    } else if (
        radians > -Math.PI / 24
    ) {
        radians = -Math.PI / 24;
    }

    cannon._rotation =
        180 * radians / Math.PI;

    wheel._rotation =
        cannon._rotation * 2;

    // Retail also redraws two aiming-guide line segments from the wheel/cannon
    // geometry every frame. Rendering detail is preserved by the SWF evidence
    // but factored out of this semantic source.
}

function applyPotionShotState(
    ball:MovieClip
):Void {
    if (!havePotion) {
        return;
    }

    ball.potioned = true;
    ball.nextFrame();

    _root.camera.scene.char.avatar.completeEvent(
        "usedPotion"
    );

    _root.camera.scene.char.avatar.deleteItem(
        14
    );

    _root.camera.scene.char2.interaction =
        "phrase";
    _root.camera.scene.char2.talkyText =
        "Thanks for your help! The fishing\n" +
        "industry is back in business!";

    delete _root.camera.scene.booga.onEnterFrame;
    _root.camera.scene.booga._visible = false;
    _root.camera.scene.boogaWall.id = undefined;

    _root.camera.scene.bubbles.nextFrame();

    havePotion = false;
}

function updateCannonBall(
    ball:MovieClip
):Void {
    // Potion shots emit intermittent green splash particles.
    if (
        ball.potioned &&
        Math.random() < 0.5
    ) {
        emitPotionTrail(ball);
    }

    ball._rotation += ball.spin;
    ball.velY += ball.gravity;

    ball._x += ball.velX;
    ball._y += ball.velY;

    if (!ball.landed) {
        // Retail continuously adjusts velY as the ball approaches ground.
        ball.velY =
            (ground - ball._y) / 4;
    }

    if (
        !booga.jumping &&
        !booga.sick &&
        !usedPotion
    ) {
        // Ordinary shots make the popup Booga jump away from the projectile.
        booga._x = ball._x + 180;
        booga.velY = -65;
        booga.play();
        booga.jumping = true;

        booga.onEnterFrame = function():Void {
            this.velY += gravity;
            this._y += this.velY;
            this._x -= 4;
            this._rotation -= 0.5;

            if (this._y >= boogaStartY) {
                delete this.onEnterFrame;
                this._y = boogaStartY;
                this._rotation = 10;
                this.jumping = false;
            }
        };

        return;
    }

    if (
        ball._y > ground + 10 &&
        !ball.landed
    ) {
        spawnWaterImpact(ball);

        ball.velX = 0;
        ball.gravity = 0;
        ball.spin = 0;
        ball.landed = true;
    }

    if (booga.hit.hitTest(ball)) {
        if (ball.potioned) {
            booga.sick = true;
        }

        ball.removeMovieClip();
    }
}

function fire():Void {
    cannon.play();

    // Retail emits 20 muzzle smoke particles. Potion shots use green smoke.
    for (
        var j:Number = 1;
        j <= 20;
        ++j
    ) {
        emitMuzzleSmoke(
            havePotion
                ? "SplashGreen"
                : "Splash"
        );
    }

    ++ballCount;

    var ball:MovieClip =
        attachMovie(
            "Ball",
            "ball" + ballCount,
            ballCount
        );

    applyPotionShotState(ball);

    ball._x =
        cannon._x +
        cannonLength *
        Math.cos(radians);

    ball._y =
        cannon._y +
        cannonLength *
        Math.sin(radians);

    ball.fired = true;

    ball.velX =
        force * Math.cos(radians);
    ball.velY =
        force * Math.sin(radians);

    ball.spin =
        Math.random() * 15 + 5;

    ball.gravity = gravity;

    ball.onEnterFrame = function():Void {
        updateCannonBall(this);
    };
}

// Helpers below stand for exact particle loops recovered from the same AVM1
// body. They do not alter persistent quest state.
function emitMuzzleSmoke(
    linkage:String
):Void {
    // Source-neutral rendering hook for the recovered 20-particle effect.
}

function emitPotionTrail(
    ball:MovieClip
):Void {
    // Source-neutral rendering hook for SplashGreen trail particles.
}

function spawnWaterImpact(
    ball:MovieClip
):Void {
    // Retail creates one expanding Wave plus 10..20 randomized Splash
    // particles and then zeros the landed ball's movement.
}

baseGround = char._y;

// The SWF writes gravity=1.5 first, then overrides it with 2.
gravity = 1.5;
gravity = 2;

if (
    _root.camera.scene.char.avatar.checkItem(14)
) {
    havePotion = true;
}

if (
    _root.camera.scene.char.avatar.checkEvent(
        "usedPotion"
    )
) {
    usedPotion = true;
}

booga.swapDepths(9000);
fg.swapDepths(10000);
booga._rotation = 10;

var loader:MovieClipLoader =
    new MovieClipLoader();
loader.loadClip("char.swf", char);

var loadCheck:MovieClip =
    createEmptyMovieClip(
        "loadCheck",
        1
    );

loadCheck.onEnterFrame = function():Void {
    if (char.loadingFinished) {
        delete this.onEnterFrame;
        initChars();
        loadCheck.removeMovieClip();
    }
};

this.onEnterFrame = rotateCannon;
this.onPress = fire;
