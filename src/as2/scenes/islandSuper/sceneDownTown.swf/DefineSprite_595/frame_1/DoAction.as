function init()
{
   if(char.avatar.checkEvent("beatBoss1"))
   {
      char1.talkyText = "Thanks for your help.\nWe'll take it from here.";
      char2.talkyText = "It's a good thing\nyou showed up!";
      char3.talkyText = "Thanks! We'll keep on\neye on things here.";
   }
   else
   {
      createEmptyMovieClip("griefCheck", getNextHighestDepth());
      griefCheck.onEnterFrame = function()
      {
         if(Math.random() * 31 * 2 < 1 && !char2.engaged)
         {
            char2.action("grief");
         }
      };
   }
   if(char.avatar.checkEvent("beatBoss6"))
   {
      char5.talkyText = "That was some\nfantastic flying!";
      delete char6.onEnterFrame;
      loader6.unloadClip(char6);
      delete char7.onEnterFrame;
      loader7.unloadClip(char7);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 12025416, 4796957, "open", 2, 1, "policeman", 9, "policeman", "policeman", 1, "pretzel", 1, "policeman");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 5718048, "open", 2, 1, 8, 9, 15, 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 16769649, 10971664, "open", 10, 1, "policeman", 40, "policeman", "policeman", 1, "pretzel", 1, "policeman");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 15383296, "open", 1, "shadow1", 1, "pretzelVendor", "pretzelVendor", 1, 1, "tongs", "pretzelVendor", 1);
   char4.avatar.nextFrame();
   char5.createNPC(200, 200, 0, 0, "specific", 1, null, 16769649, 13473846, "open", 14, "mustache1", "policeman", 9, "policeman", "policeman", 1, "pretzel", 1, "policeman");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "random");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "random");
   char7.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2417;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3506;
upLimit = 0;
downLimit = 2300;
roomName = "Down Town";
roomNo = 91;
hasItems = false;
btnNews.onRollOver = _root.useArrow;
btnNews.onRelease = function()
{
   _root.popup("superheadlines.swf", true);
};
bankExit.hitArea = bankHit;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 7;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
