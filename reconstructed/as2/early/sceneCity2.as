// Reconstructed from preserved AVM1 bytecode in sceneCity2.swf.
// Main Street — Early Poptropica room 4.

function adPrep():Void {
    for (var i:Number = 1; i <= 7; ++i) {
        this["h" + i]._visible = false;
        this["h" + i].id = undefined;
    }

    bgVector.nextFrame();
    bitmapBackground();
}

function init():Void {
    char.avatar.hideObtainedItems();
    checkNPCFriend(char4);
}

function bitmapBackground():Void {
    bgVector._visible = true;
    bdVector._visible = true;

    makeBackground();
    makeBackdrop();
}

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    char1.createNPC(
        200, 200, 0, 0,
        "random",
        "undefined",
        "both"
    );
    char1.avatar.nextFrame();

    char2.createNPC(
        0, 300, 0, 0,
        "random",
        "undefined",
        "both"
    );
    char2.avatar.nextFrame();

    char3.createNPC(
        300, 200, 0, 0,
        "random",
        "undefined",
        "both"
    );
    char3.avatar.nextFrame();

    blankNPC(char4);

    nextFrame();
}

baseGround = 1482;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3150;
upLimit = 0;
downLimit = 1320;
roomName = "Main Street";
roomNo = 4;
hasItems = false;

bitmapBackground();

// Shared gameplay.swf runtime loads player + char1..char4, then invokes
// initChars() after every loadingFinished latch closes.
_root.loadSceneChars(4);

// Timeline placement evidence:
// item3 / Signal Flag is placed at approximately (1868, 245).
