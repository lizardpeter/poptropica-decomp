// Reconstructed from preserved AVM1 bytecode in sceneGraveyard.swf.
// Aircraft Graveyard — Early Poptropica room 2.

function init():Void {
    char.avatar.hideObtainedItems();
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();
    nextFrame();
}

baseGround = 1200;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2600;
upLimit = 0;
downLimit = 950;
roomName = "Aircraft Graveyard";
roomNo = 2;
hasItems = false;

_root.makeBackground();
_root.makeBackdrop();

// Older one-character scene loader.
var loader:MovieClipLoader = new MovieClipLoader();
loader.loadClip("char.swf", char);

var loadCheck:MovieClip =
    createEmptyMovieClip("loadCheck", 1);

loadCheck.onEnterFrame = function():Void {
    if (char.loadingFinished) {
        delete this.onEnterFrame;
        initChars();
        loadCheck.removeMovieClip();
    }
};

// Timeline placement evidence:
// item5 (Jet Pack) is placed at approximately (2275, 845).
// Its symbol carries id="hit", item=5, funcName="itemHit".
// This scene also uses cloud/platform/wind-column/wall-angle collision symbols.
