function init()
{
   _root.checkNPCFriend(char1);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "random", undefined, "both");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "random", undefined, "both");
   char3.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = 825;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1548;
upLimit = 0;
downLimit = 895;
roomName = "Capn Saltys";
roomNo = 147;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
startX = 630;
startY = 560;
mmoRoomName = "Capn Saltys";
_root.makeBackground();
_root.loadSceneChars(1);
