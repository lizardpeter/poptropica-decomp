// Reconstructed from preserved AVM1 bytecode in sceneRuins.swf.
// Shark Tooth Island — Ancient Ruins (room 26).

function init():Void {
    char.avatar.hideObtainedItems();

    if (char.avatar.checkItem(16)) {
        char1.talkyText =
            "Good luck deciphering the code!";
    } else {
        // The preserved guide NPC re-runs scene init after its target action,
        // allowing the Translation Key pickup state to update immediately.
        char1.targetFunction = function():Void {
            init();
        };
    }
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        100, 100, 0, 0,
        "specific",
        2,
        undefined,
        0xB77E48,
        0x49321D,
        "squint",
        14,
        1,
        1,
        43,
        "explorer",
        "explorer",
        "explorer",
        1
    );
    char1.avatar.nextFrame();

    nextFrame();
}

baseGround = 1144;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2740;
upLimit = 0;
downLimit = 1186;
roomName = "Ancient Ruins";
roomNo = 26;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();

// item16 / Translation Key is placed at approximately (1132, 542).
// It uses the generic itemHit pickup contract.

// Older scene: player + one NPC are loaded manually.
var Chars:Array = new Array();

var loader:MovieClipLoader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

var loader1:MovieClipLoader = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);

var loadCheck:MovieClip =
    createEmptyMovieClip("loadCheck", 1);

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

// This scene also contains its own coconut projectile/environment controller.
// That behavior is independent of the Translation Key quest state and is
// reconstructed separately from the island progression model.
