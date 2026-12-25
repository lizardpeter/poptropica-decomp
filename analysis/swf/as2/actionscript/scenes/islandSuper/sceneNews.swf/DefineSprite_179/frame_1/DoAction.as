function init()
{
   _root.checkNPCFriend(char1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = 1096;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1300;
upLimit = 0;
downLimit = 1150;
roomName = "The Daily Paper";
roomNo = 100;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
startX = 642;
startY = 1096;
mmoRoomName = "The Daily Paper";
_root.makeBackground();
_root.loadSceneChars(1);
