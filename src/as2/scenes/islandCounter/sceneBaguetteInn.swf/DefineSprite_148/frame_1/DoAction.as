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
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = 933;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Moldy Baguette Inn";
roomNo = 210;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "Moldy Baguette Inn";
startX = 633;
startY = 920;
_root.makeBackground();
_root.loadSceneChars(1);
