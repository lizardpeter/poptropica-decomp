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
_root.loadSceneChars(1);
