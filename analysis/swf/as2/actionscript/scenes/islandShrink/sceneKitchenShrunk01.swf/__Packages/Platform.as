class Platform extends Entity
{
   var _height;
   var _rotation;
   var _width;
   var _x;
   var _y;
   var cos;
   var len;
   var sin;
   function Platform()
   {
      super();
      this.len = Math.sqrt(this._width * this._width + this._height * this._height) / 2;
      this.cos = Math.cos(Entity.RAD_PER_DEG * this._rotation);
      this.sin = Math.sin(Entity.RAD_PER_DEG * this._rotation);
   }
   function init()
   {
      super.init();
   }
   function baseHit(obj, dmax, res)
   {
      var _loc6_ = obj._x - this._x;
      var _loc5_ = obj._y - this._y;
      var _loc8_ = _loc6_ * this.cos + _loc5_ * this.sin;
      if(Math.abs(_loc8_) > this.len)
      {
         return false;
      }
      var _loc2_ = _loc6_ * this.sin - _loc5_ * this.cos;
      if(_loc2_ > 2 || _loc2_ < - dmax)
      {
         return false;
      }
      var _loc3_ = obj.vx * this.sin - obj.vy * this.cos;
      if(_loc3_ > 0)
      {
         return false;
      }
      res.dx = (- _loc2_) * this.sin;
      res.dy = _loc2_ * this.cos;
      res.fx = -1.2 * _loc3_ * this.sin;
      res.fy = 1.2 * _loc3_ * this.cos;
      return true;
   }
   function radiusHit(obj, radius, res)
   {
      var _loc6_ = obj._x - this._x;
      var _loc5_ = obj._y - this._y;
      var _loc8_ = _loc6_ * this.cos + _loc5_ * this.sin;
      if(Math.abs(_loc8_) > this.len)
      {
         return false;
      }
      var _loc3_ = _loc6_ * this.sin - _loc5_ * this.cos;
      if(Math.abs(_loc3_) > radius)
      {
         return false;
      }
      var _loc2_ = obj.vx * this.sin - obj.vy * this.cos;
      if(_loc2_ > 0)
      {
         return false;
      }
      res.dx = (- (_loc3_ + radius)) * this.sin;
      res.dy = (_loc3_ - radius) * this.cos;
      res.fx = -1.2 * _loc2_ * this.sin;
      res.fy = 1.2 * _loc2_ * this.cos;
      return true;
   }
   function getMinX()
   {
      return this._x - this.len;
   }
   function getMaxX()
   {
      return this._x + this.len;
   }
}
