function init()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "The Boys Bathroom";
roomNo = 103;
hasItems = false;
btnToilet1.onRollOver = btnToilet2.onRollOver = btnToilet3.onRollOver = _root.useArrow;
btnToilet1.onRelease = btnToilet2.onRelease = btnToilet3.onRelease = function()
{
   this.wait = 0;
   this.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 60)
      {
         delete this.onEnterFrame;
      }
      bubble = bubbles.Bubble.duplicateMovieClip("bubble" + bubbles.getNextHighestDepth(),bubbles.getNextHighestDepth());
      bubble._x = this._x + Math.random() * 20 - 10;
      bubble._y = this._y + Math.random() * 10 - 10;
      bubble._xscale = bubble._yscale = 0;
      bubble.onEnterFrame = function()
      {
         this._xscale = this._yscale += 5;
         if(this._xscale > 100)
         {
            this.removeMovieClip();
         }
      };
   };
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
