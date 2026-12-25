function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char1);
}
function init2()
{
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Red Dragon Common";
roomNo = 442;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "Red Dragon Common";
startX = char._x;
startY = char._y;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
