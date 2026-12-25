function adPrep()
{
}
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
baseGround = 785;
gravity = 1.5;
leftLimit = 0;
rightLimit = 912;
upLimit = 0;
downLimit = 812;
roomName = "Crop Circle Inn";
roomNo = 173;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
startX = 150;
startY = 752;
mmoRoomName = "Crop Circle Inn";
_root.makeBackground();
_root.loadSceneChars(1);
