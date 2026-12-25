class JumpBox extends MovieClip
{
   var dx;
   var dy;
   var high;
   var theta;
   var wide;
   static var WIDTH = 200;
   static var HEIGHT = 100;
   var dist = 1000;
   function JumpBox()
   {
      super();
      this.theta = 0.017453292519943295 * this._rotation;
      this.dx = Math.cos(this.theta);
      this.dy = Math.sin(this.theta);
      this.wide = WIDTH * this._xscale / 100;
      this.high = HEIGHT * this._yscale / 100;
   }
   function init()
   {
   }
   function getDist(x, y)
   {
      var _loc3_ = x - this._x;
      var _loc2_ = y - this._y;
      return Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   }
   function checkHit(x, y)
   {
      var _loc3_ = x - this._x;
      var _loc2_ = y - this._y;
      if(Math.abs(this.dx * _loc3_ + this.dy * _loc2_) > this.wide)
      {
         return false;
      }
      if(Math.abs(this.dx * _loc2_ - this.dy * _loc3_) > this.high)
      {
         return false;
      }
      return true;
   }
}
