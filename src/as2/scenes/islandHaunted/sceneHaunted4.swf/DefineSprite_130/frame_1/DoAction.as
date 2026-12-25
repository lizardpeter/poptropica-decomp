function init()
{
   if(char.avatar.checkEvent("wonHaunted"))
   {
      light._visible = false;
      delete light.onEnterFrame;
   }
   else
   {
      candles._visible = false;
      onEnterFrame = function()
      {
         if(char._x > 330)
         {
            delete onEnterFrame;
            _root.takeClick._visible = true;
            char1.onPress();
         }
      };
      char1.talkyText = "We've been waiting for you.";
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "You've brought us\nlight and everything\nwe need for our punch!");
         char1.sayFunction = function()
         {
            _root.hauntedIface.clearItems();
         };
      };
   }
   if(char.avatar.checkItem(3233, "Store"))
   {
      poster1._visible = false;
   }
}
function panToPunch()
{
   light._visible = false;
   candles._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 10)
      {
         panChar = punch;
      }
      if(wait == 80)
      {
         panChar = char;
      }
      if(wait > 100)
      {
         delete onEnterFrame;
         _root.manualSay(char1, "As a reward I've given you\n50 Poptropica Credits!");
         char1.sayFunction = function()
         {
            delete char1.sayFunction;
            _root.takeClick._visible = false;
            char1.talkyText = "Now let's get\nthis party started!";
            char1.onPress();
            char.action("celebrate");
         };
         char.avatar.completeEvent("wonHaunted");
         if(!char.avatar.checkItem(130))
         {
            char.avatar.getItem(130);
         }
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char8.createNPC(50, 50, 0, 0, "specific", 0, null, 16769649, 14713904, "open", "witch", "beautyMark", 1, "witch", "witch", 1, "witch", "broom1", 1, "witch");
   char8.avatar.nextFrame();
   char2.createNPC(50, 50, 0, 0, "specific", 1, null, 16777215, 0, "squint", "vampire", "vampire", 1, "vampire", "vampire", "vampire", "vampire", 1, "vampire", 1);
   char2.avatar.nextFrame();
   char3.createNPC(50, 50, 0, 0, "specific", 0, null, 16777215, 0, "open", "vampire", "vampire2", 1, "vampire2", "vampire2", "vampire2", "grimReaper", 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(50, 50, 0, 0, "specific", 1, null, 10999690, 2238742, "squint", "hyde", "hyde", "hyde", 1, "hyde", "hyde", 1, "cane", "hyde", 1);
   char4.avatar.nextFrame();
   char5.createNPC(50, 50, 0, 0, "specific", 1, null, 16777215, 0, "open", 1, 1, "grimReaper", 1, "grimReaper", "grimReaper", "grimReaper", "grimReaper", 1, "grimReaper");
   char5.avatar.nextFrame();
   char6.createNPC(50, 50, 0, 0, "specific", 1, null, 16769649, 15383296, "open", 1, 1, "mummy", "bald", 1, 1, 1, 1, "mummy", 1);
   char6.avatar.nextFrame();
   char7.createNPC(50, 50, 0, 0, "specific", 1, null, 16777215, 13434674, "open", 1, 1, "skeleton1", "bald", 1, 1, 1, 1, "skeleton1", 1);
   char7.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 8894000, 2831886, "open", "fm2", "gothGirl", "witch2", "witch2", "witch2", 1, "grimReaper", "broom2", 1, "witch2");
   char1.avatar.nextFrame();
   char9.createNPC(50, 50, 0, 0, "specific", 1, null, 16769649, 15383296, "squint", 1, 1, "sponsorGbMummy", 1, 1, 1, 1, 1, "sponsorGbMummy", 1);
   char9.avatar.nextFrame();
   char10.createNPC(50, 50, 0, 0, "specific", 1, null, 14202966, 16108912, "squint", 1, 1, "sponsorGbCrow", "sponsorGbCrow", "sponsorGbCrow", 1, 1, "pitchfork", "sponsorGbCrow", "sponsorGbCrow");
   char10.avatar.nextFrame();
   char11.createNPC(50, 50, 0, 0, "specific", 0, null, 8084542, 4470824, "casual", "Zombie", "Zombie", "Zombie", 30, "ZombieGirl", "MTeiffel", 1, 1, 1, 1);
   char11.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 478;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1500;
upLimit = 0;
downLimit = 560;
roomName = "Haunted House Crypt";
roomNo = 0;
hasItems = false;
_root.costumizeItems = true;
_root.createEmptyMovieClip("hauntedIface", _root.navDepth - 100);
_root.hauntedIface.loadMovie("popups/haunted/haunted_if.swf");
_root.makeBackground();
_root.loadSceneChars(11);
poster1.onRollOver = _root.useArrow;
poster1.onRelease = function()
{
   if(!char.avatar.checkItem(3233, "Store"))
   {
      char.avatar.getItem(3233, "Store");
      _root.pickedItem = 3233;
      _root.popup("getcard.swf");
      this._visible = false;
   }
};
