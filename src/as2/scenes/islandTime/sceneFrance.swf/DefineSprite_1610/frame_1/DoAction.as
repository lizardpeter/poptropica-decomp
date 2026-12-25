function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkItem(26))
   {
      char1.interaction = "phrase";
      char1.talkyText = "You have the model! Please\nbring it to Bartholdi.";
   }
   if(char.avatar.checkEvent("returnedStatuette"))
   {
      completed = true;
      char1.interaction = "chat";
      char1.q3 = "Is there anything\nelse you need?";
      char1.a3 = "Now that the study\nmodel is back we can\ncontinue construction!";
      char3.talkyText = "Well, I'd better\nget back to work.";
      char3.Static = false;
      char3.maxRight = char3._x + 300;
      char3.maxLeft = char3._x - 300;
   }
   else
   {
      char2.avatar.gotoAndPlay("sit");
      char3.avatar.gotoAndPlay("sit");
      createEmptyMovieClip("griefCheck", getNextHighestDepth());
      griefCheck.onEnterFrame = function()
      {
         if(Math.random() * 31 * 3 < 1 && !char1.engaged && !completed)
         {
            char1.action("grief");
         }
      };
   }
   if(char.avatar.checkItem(20) || char.avatar.checkEvent("returnedNotebook"))
   {
      char2.talkyText = "I see you managed to reach\nthat book on the ledge.";
   }
}
function itemInit()
{
   if(char.avatar.checkItem(20))
   {
      char2.talkyText = "I see you managed to reach\nthat book on the ledge.";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16771210, 5586989, "squint", "rat", "beardShort2", 1, 44, "eiffel", "eiffel", 1, "scroll");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 16771210, 7096868, "open", "rat", "beardShort4", "frenchman2", "frenchman", "frenchman2", "frenchman", 1, 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 1, norm, 16771210, 10066329, "open", "fisherman", "beardHair", "frenchman1", "frenchman", "frenchman1", "frenchman", 1, "mallet");
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2240;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2680;
upLimit = 0;
downLimit = 2278;
roomName = "Statue of Liberty";
roomNo = 48;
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
