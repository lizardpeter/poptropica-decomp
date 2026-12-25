function adPrep()
{
   for(i = 1; i <= 7; i++)
   {
      this["h" + i]._visible = false;
      this["h" + i].id = null;
   }
   bgVector.nextFrame();
   bitmapBackground();
}
function init()
{
   char.avatar.hideObtainedItems();
   _root.checkNPCFriend(char4);
}
function bitmapBackground()
{
   bgVector._visible = true;
   bdVector._visible = true;
   _root.makeBackground();
   _root.makeBackdrop();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "random", undefined, "both");
   char1.avatar.nextFrame();
   char2.createNPC(0, 300, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   char3.createNPC(300, 200, 0, 0, "random", undefined, "both");
   char3.avatar.nextFrame();
   _root.blankNPC(char4);
   _root.nextFrame();
}
baseGround = 1482;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3150;
upLimit = 0;
downLimit = 1320;
roomName = "Main Street";
roomNo = 4;
hasItems = false;
bitmapBackground();
_root.loadSceneChars(4);
