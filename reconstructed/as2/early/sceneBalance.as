// Reconstructed from preserved AVM1 bytecode in sceneBalance.swf.
// Semantic reconstruction: the scene-local loader and NPC setup reflect the
// preserved retail bytecode. Original source formatting/comments are not known.

var Chars:Array;
var loader:MovieClipLoader;
var loader1:MovieClipLoader;
var loadCheck:MovieClip;

function init():Void {
    char.avatar.hideObtainedItems();
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    // Exact 20-argument createNPC call recovered from AVM1 stack order.
    char1.createNPC(
        0, 0, 0, 0,
        "specific",
        1,
        undefined,
        0xFFDFD5,
        0xFFDFD5,
        "open",
        "scuba",
        1,
        "scuba",
        31,
        "scuba",
        "scuba",
        1,
        2,
        1,
        "scuba"
    );
    char1.avatar.nextFrame();

    nextFrame();
}

baseGround = 1800;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1964;
upLimit = 0;
downLimit = 1600;
roomName = "Storage Cavern";
roomNo = 8;
hasItems = false;

_root.makeBackground();

// This scene predates/does not use the later shared loadSceneChars() helper.
// It explicitly loads player + one NPC and waits for both loading latches.
Chars = new Array();

loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);

loadCheck =
    createEmptyMovieClip("loadCheck", getNextHighestDepth());

loadCheck.onEnterFrame = function():Void {
    if (Chars.length <= 0) {
        delete this.onEnterFrame;
        initChars();
        loadCheck.removeMovieClip();
        return;
    }

    for (var i:Number = 0; i < Chars.length; ++i) {
        if (Chars[i].loadingFinished) {
            Chars.splice(i, 1);
        }
    }
};

// Clip-event evidence on the cavern NPC exposes:
//     talkyText = "Glow sticks are the coolest!"
//
// The world item placed in this scene is item 4, the Glow Stick. Its generic
// collision acquisition is handled by LegacyItemPickup.itemHit().
