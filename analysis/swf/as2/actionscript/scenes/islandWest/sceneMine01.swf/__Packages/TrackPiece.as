class TrackPiece extends MovieClip
{
   var cos;
   var sin;
   static var RADIUS = 100;
   var hittable = true;
   function TrackPiece()
   {
      super();
      var _loc3_ = 0.017453292519943295 * this._rotation;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
      this._visible = false;
   }
   function testHit(obj, r)
   {
      var _loc5_ = obj.x - this._x;
      var _loc4_ = obj.y - this._y;
      if(Math.abs(_loc5_ * this.cos + _loc4_ * this.sin) > r + RADIUS * this._xscale / 100)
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
}
