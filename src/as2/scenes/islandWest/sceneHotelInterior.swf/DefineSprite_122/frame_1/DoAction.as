function init()
{
   _root.checkNPCFriend(char1);
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "West Common";
roomNo = 400;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "West Common";
startX = char._x;
startY = char._y;
_root.makeBackground();
_root.loadSceneChars(1);
