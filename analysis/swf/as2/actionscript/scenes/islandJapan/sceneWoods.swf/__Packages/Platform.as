class Platform extends Entity
{
   var _alpha;
   var _rotation;
   var _x;
   var _xscale;
   var _y;
   var cos;
   var sin;
   var wide;
   static var WIDTH = -1;
   function Platform()
   {
      super();
      this._alpha = 0;
   }
   static function InitWidth(clip)
   {
      var _loc1_ = clip.attachMovie("Platform","PlatformInit",clip.getNextHighestDepth());
      WIDTH = _loc1_._width / 2;
      _loc1_.removeMovieClip();
   }
   function init()
   {
      var _loc2_ = this._rotation * 0.017453292519943295;
      this.sin = Math.sin(_loc2_);
      this.cos = Math.cos(_loc2_);
      this.wide = WIDTH * (this._xscale / 100);
   }
   function doHit(p)
   {
      var _loc5_ = p._x - this._x;
      var _loc4_ = p._y - this._y;
      if(Math.abs(_loc5_ * this.cos + _loc4_ * this.sin) > this.wide)
      {
         return null;
      }
      var _loc3_ = _loc5_ * this.sin - _loc4_ * this.cos;
      if(_loc3_ < 0)
      {
         return null;
      }
      if(_loc3_ > p.radius)
      {
         return null;
      }
      if(p.vx * this.sin - p.vy * this.cos > 0)
      {
         return null;
      }
      p._x -= (p.radius - _loc3_) * (- this.sin);
      p._y -= (p.radius - _loc3_) * this.cos;
      p.omega = (p.vx * this.cos + p.vy * this.sin) / p.radius;
      _loc3_ = p.vx * this.sin - p.vy * this.cos;
      return {fx:1.9 * _loc3_ * (- this.sin),fy:1.9 * _loc3_ * this.cos};
   }
}
