// Reconstructed from preserved AVM1 bytecode in sceneTemple3.swf.
// Shark Tooth Island — Temple Treasure Room (room 29).

function init():Void {
    char.avatar.hideObtainedItems();
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();
    nextFrame();
}

baseGround = 830;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2456;
upLimit = 0;
downLimit = 876;
roomName = "Temple Treasure Room";
roomNo = 29;
hasItems = false;

_root.makeBackground();

// item15 / Key Ingredient is placed at approximately (463, 561).
// Its symbol uses the generic itemHit pickup contract.
//
// The room's upward exit returns directly to Main Street at (1285, 1110).
// That is the reverse side of Main Street's secret Temple3 shortcut.

// Older one-character loader.
var loader:MovieClipLoader =
    new MovieClipLoader();

loader.loadClip(
    "char.swf",
    char
);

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

// This room also contains the same temple enemy controller family used by
// Temple Dungeon plus a FairyDust particle system. Neither changes persistent
// island quest state.
