class Platform extends MovieClip
{
   var cos;
   var radius;
   var sin;
   var hittable = true;
   function Platform()
   {
      super();
      this.radius = Math.sqrt(this._width * this._width + this._height * this._height) / 2;
      this._alpha = 0;
      var _loc3_ = this._rotation * 0.017453292519943295;
      this.sin = Math.sin(_loc3_);
      this.cos = Math.cos(_loc3_);
   }
   function doHit(p, forces)
   {
      var _loc6_ = p._x - this._x;
      var _loc5_ = p._y - this._y;
      if(Math.abs(_loc6_ * this.cos + _loc5_ * this.sin) > this.radius + p.radius)
      {
         return false;
      }
      var _loc2_ = _loc6_ * this.sin - _loc5_ * this.cos;
      if(_loc2_ > 0 || _loc2_ < -30)
      {
         return false;
      }
      if(p.vx * this.sin - p.vy * this.cos > 0)
      {
         return false;
      }
      forces.dx = (- _loc2_) * this.sin;
      forces.dy = _loc2_ * this.cos;
      _loc2_ = p.vx * this.sin - p.vy * this.cos;
      forces.fx += _loc2_ * (- this.sin);
      forces.fy += _loc2_ * this.cos;
      return true;
   }
}
