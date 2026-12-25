function init()
{
   _root.checkNPCFriend(char6);
   delete char4.onEnterFrame;
   loader4.unloadClip(char4);
   if(char.avatar.checkEvent("usedPotion"))
   {
      char2.talkyText = "Thanks to you our\nisland is safe again!";
      char3.talkyText = "Thanks to you our\nisland is safe again!";
   }
   if(char.avatar.checkItem(15) || char.avatar.checkEvent("madePotion"))
   {
   }
   else
   {
      secretExit.id = null;
      secretExit._visible = false;
      secretHole._visible = false;
   }
   if(char.avatar.checkItem(13))
   {
      char1.talkyText = "Now your outfit's complete!";
   }
   else
   {
      char1.sayFunction = function()
      {
         item = 13;
         char.avatar.getItem(item);
         _root.pickedItem = item;
         _root.popup("getcard.swf");
         char1.interaction = "phrase";
         char1.talkyText = "Now your outfit's complete!";
         char1.sayFunction = null;
      };
   }
   if(char.avatar.checkItem(10))
   {
      char5.talkyText = "Enjoy your drink!";
   }
   else
   {
      char5.sayFunction = function()
      {
         item = 10;
         char.avatar.getItem(item);
         _root.pickedItem = item;
         _root.popup("getcard.swf");
         char5.talkyText = "Enjoy your drink!";
         char5.sayFunction = null;
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16705078, 7159843, "squint", 1, "sideBurns", 1, "finVendor", "finVendor", "finVendor", "shark", 1);
   char1.avatar.nextFrame();
   char2.createNPC(300, 300, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   char3.createNPC(100, 200, 0, 0, "random", undefined, "both");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, norm, 15842911, 7881505, "squint", "greekWarrior", "greekWarrior", "greekWarrior", 31, "greekWarrior", "greekWarrior", "greekWarrior", "greekSpear");
   char4.avatar.nextFrame();
   char5.createNPC(100, 100, 0, 0, "specific", 1, norm, 12025416, 4796957, "squint", 5, "shadow2", 1, 35, "bare", 13, 1, "guitar", "lei", 1);
   char5.avatar.nextFrame();
   _root.blankNPC(char6);
   _root.nextFrame();
}
baseGround = 1400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4510;
upLimit = 0;
downLimit = 1156;
roomName = "Main Street";
roomNo = 20;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
_root.loadSceneChars(6);
