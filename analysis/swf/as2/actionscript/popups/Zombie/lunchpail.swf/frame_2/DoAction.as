function init()
{
   var _loc4_ = 0;
   var _loc3_ = this["scrap" + _loc4_];
   while(_loc3_ != null)
   {
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onPress = doGrab;
      _loc3_.onRelease = _loc3_.onReleaseOutside = doRelease;
      scraps.push(_loc3_);
      _loc4_ = _loc4_ + 1;
      _loc3_ = this["scrap" + _loc4_];
   }
   bounds._visible = false;
   if(_root.camera.scene.char.avatar.checkItem(_root.camera.scene.subwayPassNum) == true)
   {
      pass._visible = false;
   }
   else
   {
      _root.popupClose._visible = false;
      pass._rotation = -40 + 80 * Math.random();
      pass.onRollOver = _root.useArrow;
      pass.onPress = clickPass;
   }
}
function doGrab()
{
   hx = - this._xmouse;
   hy = - this._ymouse;
   this.onEnterFrame = doMove;
}
function doRelease()
{
   delete this.onEnterFrame;
}
function doMove()
{
   this._x = this._parent._xmouse + hx;
   this._y = this._parent._ymouse + hy;
   if(this._x - this._width / 2 < bounds._x)
   {
      this._x = bounds._x + this._width / 2;
   }
   else if(this._x + this._width / 2 > bounds._x + bounds._width)
   {
      this._x = bounds._x + bounds._width - this._width / 2;
   }
   if(this._y - this._height / 2 < bounds._y)
   {
      this._y = bounds._y + this._height / 2;
   }
   else if(this._y + this._height / 2 > bounds._y + bounds._height)
   {
      this._y = bounds._y + bounds._height - this._height / 2;
   }
}
function clickPass()
{
   var _loc3_;
   var _loc2_ = scraps.length - 1;
   while(_loc2_ >= 0)
   {
      _loc3_ = scraps[_loc2_];
      delete _loc3_.onPress;
      delete _loc3_.onRelease;
      _loc2_ = _loc2_ - 1;
   }
   delete this.onPress;
   delete this.onRelease;
   this.swapDepths(this._parent.getNextHighestDepth());
   this.accel = 0;
   this.speed = 0;
   this.wait = 0;
   this.onEnterFrame = doBounce;
}
function doBounce()
{
   this.accel = (150 - this._xscale) / 10;
   this.speed += this.accel;
   this.speed *= 0.9;
   this._xscale = this._yscale += this.speed;
   this._rotation += (- this._rotation) / 8;
   if(this.wait++ == 60)
   {
      delete this.onEnterFrame;
      doEnd();
   }
}
function doEnd()
{
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.camera.scene.getSubwayPass();
   _root.popupClip.removeMovieClip();
}
var hx;
var hy;
var scraps = [];
init();
