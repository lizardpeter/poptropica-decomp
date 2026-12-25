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
baseGround = 756;
gravity = 1.5;
leftLimit = 0;
rightLimit = 768;
upLimit = 0;
downLimit = 789;
roomName = "Coconut";
roomNo = 23;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "Coconut";
startX = 382;
startY = 540;
fg.swapDepths(70000);
_root.makeBackground();
_root.loadSceneChars(1);
