function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkItem(23))
   {
      char2.q3 = "<FONT COLOR='#015201'>I have the golden vase!</FONT>";
      char2.a3 = "Thank you! As a reward,\nyou may speak to the\noracle on the hill.";
      char2.chatFunction3 = function()
      {
         char2.sayFunction = function()
         {
            char.avatar.deleteItem(23);
            char.avatar.completeEvent("returnedVase");
            _root.pickedItem = 23;
            _root.giveTarget = char2;
            _root.popup("givecard.swf");
            char2.giveFunction = function()
            {
               vase.nextFrame();
               char2.action("celebrate");
               char1.action("celebrate");
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.talkyText = "Thank you for retrieving the\nvase! As a reward, you may speak\nto the oracle on the hill.";
            char2.interaction = "phrase";
            char2.talkyText = "Thank you for retrieving the\nvase! As a reward, you may speak\nto the oracle on the hill.";
            char2.sayFunction = null;
         };
         char2.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedVase"))
   {
      vase.nextFrame();
      char2.interaction = "phrase";
      char2.talkyText = "Thank you for retrieving the\nvase! As a reward, you may speak\nto the oracle on the hill.";
      char1.talkyText = "Thank you for retrieving the\nvase! As a reward, you may speak\nto the oracle on the hill.";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, norm, 15842911, 7881505, "open", "greekWarrior", 1, "greekWarrior", 31, "greekWarrior", "greekWarrior", "greekWarrior", "greekSpear");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 15842911, 5586989, "squint", "greekWarrior", "beardShort2", "greekWarrior", 31, "greekWarrior", "greekWarrior", "greekWarrior", "greekSpear");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, norm, 15842911, 13421772, "squint", "greekWiseGuy", "beardGreek", 1, 35, "greekWiseGuy", 1, 1, "staff");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, norm, 15842911, 3355443, "open", 1, "laurels", 1, 35, "greekGuy", 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(200, 200, 0, 0, "specific", 0, norm, 15842911, 3355443, "open", 11, 1, 1, "greekLady", "greekLady", "greekLady", 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1630;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4316;
upLimit = 0;
downLimit = 1688;
roomName = "Ancient Greece";
roomNo = 54;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
var loader5 = new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
