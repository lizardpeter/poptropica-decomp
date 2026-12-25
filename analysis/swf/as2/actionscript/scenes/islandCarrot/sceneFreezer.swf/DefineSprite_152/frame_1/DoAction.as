function init()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1052;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1045;
upLimit = 0;
downLimit = 1052;
roomName = "Factory Freezer Room";
roomNo = 77;
hasItems = false;
cold = true;
btnSecurity.hitArea = hitSecurity;
btnSecurity.onRollOver = _root.useArrow;
btnSecurity.onRelease = function()
{
   char.clickClipTarget(this);
};
btnSecurity.targetFunction = function()
{
   _root.popup("security.swf",true);
};
var charMatrix = new flash.geom.Matrix();
reflectionHeight = 44;
groundHeight = 969;
var charBitmap = new flash.display.BitmapData(rightLimit,reflectionHeight,true,16777215);
charMatrix.translate(0,reflectionHeight - groundHeight);
this.onEnterFrame = function()
{
   charBitmap.fillRect(charBitmap.rectangle,16777215);
   createEmptyMovieClip("charReflect",100);
   charReflect.attachBitmap(charBitmap,1);
   charBitmap.draw(this,charMatrix);
   charReflect._y = groundHeight + reflectionHeight;
   charReflect._yscale = -100;
   charReflect._alpha = 25;
   charReflect.setMask(maskReflect);
};
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
