// Reconstructed from original gameplay.swf AVM1.
// Shared scene runtime used by AS2 island SWFs.

function loadSceneChars(char_cnt:Number):Void {
    numChars = char_cnt + 1;
    Chars = new Array();

    Chars.push(camera.scene.char);

    var listener:Object = new Object();

    listener.onLoadError = function(
        mc:MovieClip,
        errorCode:String,
        httpStatus:Number
    ):Void {
        trace("fr1 loadSceneChars: err " + errorCode + " loading " + mc);
    };

    listener.onLoadProgress = function(
        mc:MovieClip,
        bytesLoaded:Number,
        bytesTotal:Number
    ):Void {
        var percent:Number =
            Math.round(100 * bytesLoaded / bytesTotal);
    };

    var loader:MovieClipLoader = new MovieClipLoader();
    loader.addListener(listener);

    loader.loadClip("char.swf", camera.scene.char);

    for (var i:Number = 1; i < numChars; ++i) {
        var mc:MovieClip = camera.scene["char" + i];
        Chars.push(mc);

        if (mc.isCreature) {
            loader.loadClip("creature.swf", mc);
        } else {
            loader.loadClip("char.swf", mc);
        }
    }

    var loadCheck:MovieClip =
        createEmptyMovieClip("loadCheck", getNextHighestDepth());

    loadCheck.onEnterFrame = function():Void {
        for (var i:Number = 0; i < Chars.length; ++i) {
            if (Chars[i] != undefined && Chars[i].loadingFinished) {
                Chars[i] = undefined;
                numChars -= 1;
            }
        }

        if (numChars == 0) {
            delete this.onEnterFrame;
            camera.scene.initChars();
            this.removeMovieClip();
        }
    };
}

function blankNPC(npc:MovieClip):Void {
    npc.createNPC(
        0, 0, 0, 0,
        "specific",
        1,
        undefined,
        0, 0,
        1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
    );
    npc.avatar.nextFrame();
}

function makeBackground(
    source_mc:MovieClip,
    base:MovieClip,
    bg:MovieClip,
    rightLim:Number,
    downLim:Number
):Void {
    if (!base) {
        base = camera.scene;
    }
    if (!source_mc) {
        source_mc = base.bgVector;
    }
    if (!bg) {
        bg = base.bg;
    }
    if (!rightLim) {
        rightLim = base.rightLimit;
    }
    if (!downLim) {
        downLim = base.downLimit;
    }

    makeBitmap(
        source_mc,
        base,
        bg,
        rightLim,
        downLim,
        true,
        0x139FFE
    );
}

function makeBackdrop(
    source_mc:MovieClip,
    base:MovieClip,
    bd:MovieClip,
    rightLim:Number,
    downLim:Number
):Void {
    if (!base) {
        base = camera.scene;
    }
    if (!source_mc) {
        source_mc = base.bdVector;
    }
    if (!bd) {
        bd = base.bd;
    }
    if (!rightLim) {
        rightLim = base.rightLimit;
    }
    if (!downLim) {
        downLim = base.downLimit;
    }

    makeBitmap(
        source_mc,
        base,
        bd,
        rightLim,
        downLim,
        false,
        0xFF139FFE,
        base.bdScale
    );
}
