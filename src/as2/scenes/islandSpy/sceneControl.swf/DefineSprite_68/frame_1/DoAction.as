function init()
{
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2900;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4976;
upLimit = 0;
downLimit = 2780;
roomName = "Control Center Exterior";
roomNo = 37;
hasItems = false;
btnDoor.onRollOver = _root.useArrow;
btnDoor.onRelease = function()
{
   char.clickClipTarget(this);
};
btnDoor.targetFunction = function()
{
   _root.popup("spydoor.swf", true);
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
