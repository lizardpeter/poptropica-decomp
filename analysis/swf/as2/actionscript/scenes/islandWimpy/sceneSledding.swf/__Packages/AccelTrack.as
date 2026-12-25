class AccelTrack extends MovieClip
{
   var cos;
   var radius;
   var sin;
   static var RAD_PER_DEG = 0.017453292519943295;
   var isTrack = true;
   var hittable = true;
   function AccelTrack()
   {
      super();
      this.radius = Math.sqrt(this._width * this._width + this._height * this._height) / 2;
      var _loc3_ = RAD_PER_DEG * this._rotation;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
      this._visible = false;
   }
   function testHit(obj, r)
   {
      var _loc5_ = obj.x - this._x;
      var _loc4_ = obj.y - this._y;
      if(Math.abs(_loc5_ * this.cos + _loc4_ * this.sin) > r + this.radius)
      {
         return false;
      }
      var _loc3_ = _loc5_ * this.sin - _loc4_ * this.cos;
      if(_loc3_ > 0 || Math.abs(_loc3_) > r)
      {
         return false;
      }
      obj._x -= _loc3_ * this.sin;
      obj._y -= _loc3_ * (- this.cos);
      _loc3_ = obj.vx * this.sin - obj.vy * this.cos;
      obj.force.fx += -0.6 * _loc3_ * this.sin + 2 * this.cos;
      obj.force.fy += 0.6 * _loc3_ * this.cos + 2 * this.sin;
      obj.force.ftheta += 0.2 * (this._rotation - obj._rotation);
      return true;
   }
}
