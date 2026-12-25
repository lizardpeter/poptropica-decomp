class MovingTrack extends MovieClip
{
   var cos;
   var destR;
   var onEnterFrame;
   var sin;
   var LEN = 200;
   var hittable = true;
   function MovingTrack()
   {
      super();
      var _loc3_ = 0.017453292519943295 * this._rotation;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
   }
   function testHit(obj, r)
   {
      var _loc5_ = obj.x - this._x;
      var _loc4_ = obj.y - this._y;
      var _loc6_ = _loc5_ * this.cos + _loc4_ * this.sin;
      if(_loc6_ < - r || _loc6_ > r + this.LEN * this._xscale / 100)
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
      obj.force.fx += -0.8 * _loc3_ * this.sin;
      obj.force.fy += 0.8 * _loc3_ * this.cos;
      obj.force.dx = this.cos;
      obj.force.dy = this.sin;
      return true;
   }
   function rotateTo(deg)
   {
      if(deg - this._rotation > 180)
      {
         deg -= 360;
      }
      else if(deg - this._rotation < -180)
      {
         deg += 360;
      }
      this.destR = deg;
      this.onEnterFrame = this.doRotate;
   }
   function doRotate()
   {
      this._rotation += (this.destR - this._rotation) / 8;
      if(Math.abs(this.destR - this._rotation) < 1)
      {
         this._rotation = this.destR;
         delete this.onEnterFrame;
      }
      var _loc2_ = 0.017453292519943295 * this._rotation;
      this.sin = Math.sin(_loc2_);
      this.cos = Math.cos(_loc2_);
   }
}
