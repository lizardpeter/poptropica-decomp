// Reconstructed from preserved AVM1 bytecode in sceneCommon.swf.
// PopShop — Early Poptropica room 10 / common room.

function initChars():Void {
    char.createBackPlayer();
    char.avatar.nextFrame();

    blankNPC(char1);

    nextFrame();
}

function init():Void {
    checkNPCFriend(char1);
}

baseGround = 680;
gravity = 1.5;
leftLimit = 0;
rightLimit = 700;
upLimit = 0;
downLimit = 700;
roomName = "PopShop";
roomNo = 10;
hasItems = false;

useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "PopShop";

startX = 468;
startY = 656;

_root.makeBackground();

// Shared runtime loads player + one NPC.
_root.loadSceneChars(1);
