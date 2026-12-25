function init()
{
   if(char.avatar.checkItem(1002))
   {
      delete char1.onEnterFrame;
      delete char2.onEnterFrame;
      char1._visible = char2._visible = false;
   }
   else if(char.avatar.checkEvent("savedBoy"))
   {
      char1.followPlayer(char);
      char2.followPlayer(char1);
   }
   else
   {
      char1.sayFunction = function()
      {
         char1.followPlayer(char);
         char2.followPlayer(char1);
         char.avatar.completeEvent("savedBoy");
         char1.sayFunction = null;
         char2.sayFunciton = null;
      };
      char2.sayFunction = function()
      {
         char1.followPlayer(char);
         char2.followPlayer(char1);
         char.avatar.completeEvent("savedBoy");
         char1.sayFunction = null;
         char2.sayFunciton = null;
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(300, 100, 0, 0, "specific", 1, norm, 14851698, 14803425, "squint", "oldExplorer", "beardLong", 1, "oldExplorer", "explorer", "explorer", "explorer", "oldExplorer");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, norm, 14194002, 5912084, "open", 12, 1, 1, 10, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 900;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1940;
upLimit = 0;
downLimit = 778;
roomName = "Castaway Island";
roomNo = 22;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
_root.loadSceneChars(2);
