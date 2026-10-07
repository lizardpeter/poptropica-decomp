// Reconstructed from preserved AVM1 bytecode in sceneGarden.swf.
// Giant's Garden — Early Poptropica room 1.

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
roomName = "Giant's Garden";
roomNo = 1;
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
// item1 (Water Bucket) is placed at approximately (2385, 903).
// Its symbol carries id="hit", item=1, funcName="itemHit".
