function init()
{
   var _loc2_ = this.attachMovie("Steam","steamClip",1);
   bitmap = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
   bitmap.draw(_loc2_);
   _loc2_.removeMovieClip();
   this.onEnterFrame = doSteam;
}
function doSteam()
{
   var _loc2_;
   var _loc3_ = parts.length - 1;
   while(_loc3_ >= 0)
   {
      _loc2_ = parts[_loc3_];
      _loc2_._x += _loc2_.vx;
      _loc2_._y += _loc2_.vy;
      _loc2_.vy *= 0.9;
      _loc2_.vx *= 0.9;
      _loc2_._alpha -= 4;
      _loc2_._xscale = _loc2_._yscale += 2;
      _loc3_ = _loc3_ - 1;
   }
   if(_loc2_ != null && _loc2_._alpha <= 4)
   {
      parts.shift();
      _loc2_.removeMovieClip();
   }
   _loc2_ = this.createEmptyMovieClip("s" + count,count++);
   _loc2_.attachBitmap(bitmap,1,null,true);
   _loc2_._x = 4 + 8 * Math.random() - _loc2_._width / 2;
   _loc2_._y = -6 + 12 * Math.random() - _loc2_._height / 2;
   _loc2_.vy = -4 + 8 * Math.random();
   _loc2_.vx = 20 + 20 * Math.random();
   _loc2_._alpha = 80 + 20 * Math.random();
   _loc2_._xscale = _loc2_._yscale = 128 + 64 * Math.random();
   parts.push(_loc2_);
}
var parts = [];
var count = 0;
var time = 0;
var count = 0;
var bitmap;
init();
this.onEnterFrame = doSteam;
