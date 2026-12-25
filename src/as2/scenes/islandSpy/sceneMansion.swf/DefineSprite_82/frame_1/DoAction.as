function init()
{
   if(char.avatar.checkEvent("cutBars"))
   {
      openWindow();
   }
   else
   {
      exitHit._visible = false;
      btnBars.onRollOver = _root.useArrow;
      btnBars.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      if(char.avatar.checkItem(62))
      {
         btnBars.targetFunction = function()
         {
            _root.popup("spybars.swf", true);
         };
      }
      else
      {
         btnBars.targetFunction = function()
         {
            _root.manualSay(char, "I can't get through\nthese bars with\nmy bare hands!");
         };
      }
   }
}
function init2()
{
}
function openWindow()
{
   btnBars.nextFrame();
   delete btnBars.onRollOver;
   delete btnBars.onRelease;
   exitHit._visible = true;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2604;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3988;
upLimit = 0;
downLimit = 2712;
roomName = "The Mansion";
roomNo = 34;
hasItems = false;
btnDoor.onRollOver = _root.useArrow;
btnDoor.onRelease = function()
{
   char.clickClipTarget(this);
};
btnDoor.targetFunction = function()
{
   doorZap.wait = 0;
};
var translateMatrix = new flash.geom.Matrix();
var bgBitmap = new flash.display.BitmapData(2800, downLimit, false, 4294967295.0);
var bgBitmap2 = new flash.display.BitmapData(rightLimit - 2800, downLimit, false, 4294967295.0);
var half1 = bg.createEmptyMovieClip("half1", bg.getNextHighestDepth());
var half2 = bg.createEmptyMovieClip("half2", bg.getNextHighestDepth());
bg.half1.attachBitmap(bgBitmap, bg.half1.getNextHighestDepth());
bg.half2.attachBitmap(bgBitmap2, bg.half2.getNextHighestDepth());
translateMatrix.translate(-2800, 0);
bgBitmap.draw(bgVector);
bgBitmap2.draw(bgVector, translateMatrix);
bgVector._visible = false;
bg.half2._x = 2799;
var Chars = new Array();
numChars = 0;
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
