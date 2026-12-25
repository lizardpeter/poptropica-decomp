function init()
{
   if(char.avatar.checkEvent("gotClue7"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      cage.nextFrame();
      openedCage = true;
   }
   else
   {
      btnLock.onRollOver = _root.useArrow;
      btnLock.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnLock.targetFunction = function()
      {
         _root.manualSay(char, "It's locked, and my laser\npen won't cut through\nthis type of metal.");
      };
   }
}
function init2()
{
}
function openCage()
{
   openedCage = true;
   _root.showSound("boom", cage._x, cage._y + 70, 5);
   cage.nextFrame();
   cage.swapDepths(char1);
   btnLock._visible = false;
   char1.talkyText = "Wow, I'm glad I'm\nstill in one piece!";
   char1.targetFunction = function()
   {
      char1.targetFunction = null;
      _root.takeClick._visible = true;
      char1.sayFunction = function()
      {
         _root.showSay(char1, "Here, take these\nultra vision goggles.");
         char1.sayFunction = function()
         {
            char.avatar.getItem(61);
            _root.pickedItem = 61;
            _root.popup("getcard.swf");
            getFunction = function()
            {
               _root.showSay(char1, "You'll also need\nthis important clue.");
               char1.sayFunction = function()
               {
                  char.avatar.completeEvent("gotClue7");
                  _root.pickedItem = 68;
                  _root.popup("getcard.swf");
                  char1.sayFunction = null;
                  getFunction = function()
                  {
                     char1.checkHits = true;
                     char1.isChar = true;
                     char1.clickClipTarget(agentExit);
                     agentExit.targetFunction = function()
                     {
                        char1._visible = false;
                        delete char1.onEnterFrame;
                        loader1.unloadClip(char1);
                        _root.takeClick._visible = false;
                     };
                     getFunction = null;
                  };
               };
            };
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 15383296, "squint", 10, "beautyMark", "funGlass3", "promHair", "promDress", 1, 1, 1, "necklace", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1680;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2502;
upLimit = 0;
downLimit = 1577;
roomName = "The Greenhouse";
roomNo = 68;
hasItems = false;
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var Chars = new Array();
numChars = 1;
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
