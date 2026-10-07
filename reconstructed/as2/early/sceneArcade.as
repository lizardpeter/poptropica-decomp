// Reconstructed from preserved AVM1 bytecode in sceneArcade.swf.
// Arcade — Early Poptropica room 11 / multiplayer common room.

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();
    nextFrame();
}

baseGround = 760;
gravity = 1.5;
leftLimit = 0;
rightLimit = 796;
upLimit = 0;
downLimit = 782;
roomName = "Arcade";
roomNo = 11;
hasItems = false;

useTargetControl = true;
common = true;
chatRoom = true;
red5 = true;
mmoRoomName = "Arcade";

startX = 400;
startY = 354;

_root.makeBackground();

// This common room uses the older manual one-character loader rather than
// gameplay.swf's loadSceneChars() helper.
var Chars:Array = new Array();

var loader:MovieClipLoader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);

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
