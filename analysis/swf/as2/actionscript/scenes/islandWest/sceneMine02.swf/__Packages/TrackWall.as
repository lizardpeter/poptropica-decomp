class TrackWall extends MovieClip
{
   var cos;
   var hittable;
   var sin;
   function TrackWall()
   {
      super();
      this.hittable = true;
      var _loc3_ = 0.017453292519943295 * (this._rotation - 90);
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
      this._visible = false;
   }
   function testHit(obj, r)
   {
      var _loc5_ = obj.x - this._x;
      var _loc4_ = obj.y - this._y;
      var _loc6_ = _loc5_ * this.cos + _loc4_ * this.sin;
      if(_loc6_ < - r || _loc6_ > this._height + r)
      {
         return false;
      }
      var _loc3_ = _loc5_ * this.sin - _loc4_ * this.cos;
      if(Math.abs(_loc3_) > r)
      {
         return false;
      }
      obj._x += _loc3_ * this.sin;
      obj._y += _loc3_ * (- this.cos);
      _loc3_ = obj.vx * this.sin - obj.vy * this.cos;
      obj.force.fx += -2 * _loc3_ * this.sin;
      obj.force.fy += 2 * _loc3_ * this.cos;
      this._parent._parent.hitWall();
      return true;
   }
}
