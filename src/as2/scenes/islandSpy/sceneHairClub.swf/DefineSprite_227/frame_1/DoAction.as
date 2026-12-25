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
baseGround = 970;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1350;
upLimit = 0;
downLimit = 1077;
roomName = "The Hair Club";
roomNo = 17;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
startX = 675;
startY = 940;
mmoRoomName = "The Hair Club";
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
_root.loadSceneChars(1);
