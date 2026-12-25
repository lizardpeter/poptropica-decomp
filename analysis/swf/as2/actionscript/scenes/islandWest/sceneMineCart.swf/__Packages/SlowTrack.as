class SlowTrack extends MovieClip
{
   var cos;
   var sin;
   static var RADIUS = 100;
   var hittable = true;
   function SlowTrack()
   {
      super();
      var _loc3_ = 0.017453292519943295 * this._rotation;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
      this._visible = false;
   }
   function testHit(obj, r)
   {
      var _loc3_ = obj.x - this._x;
      var _loc2_ = obj.y - this._y;
      if(Math.abs(_loc3_ * this.cos + _loc2_ * this.sin) > r + RADIUS * this._xscale / 100)
      {
         return false;
      }
      var _loc5_ = _loc3_ * this.sin - _loc2_ * this.cos;
      if(_loc5_ > 0 || Math.abs(_loc5_) > r)
      {
         return false;
      }
      obj.vx *= 0.86;
      obj.vy *= 0.86;
      return false;
   }
}
