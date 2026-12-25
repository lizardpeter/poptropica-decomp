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
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 16769649, 15383296, "squint", 10, 1, 1, "agentGirl", "agent1", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = 892;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1060;
upLimit = 0;
downLimit = 950;
roomName = "Airlines";
roomNo = 110;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
startX = 680;
startY = 630;
_root.makeBackground();
_root.loadSceneChars(1);
