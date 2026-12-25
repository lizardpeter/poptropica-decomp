class Ray
{
   var cos;
   var sin;
   var x;
   var y;
   function Ray(sx, sy, cosine, sine)
   {
      this.x = sx;
      this.y = sy;
      this.cos = cosine;
      this.sin = sine;
   }
   function cross(r)
   {
      return this.cos * r.sin - this.sin * r.cos;
   }
   function getT(r)
   {
      var _loc3_ = this.cos * (r.x - this.x) + this.sin * (r.y - this.y);
      if(_loc3_ < 0)
      {
         return null;
      }
      _loc3_ = this.cos * r.sin - this.sin * r.cos;
      if(_loc3_ == 0)
      {
         return null;
      }
      return (this.cos * (this.y - r.y) - this.sin * (this.x - r.x)) / _loc3_;
   }
   function testHit(r)
   {
      var _loc3_ = this.cos * (r.x - this.x) + this.sin * (r.y - this.y);
      if(_loc3_ < 0)
      {
         return null;
      }
      _loc3_ = this.cos * r.sin - this.sin * r.cos;
      if(_loc3_ == 0)
      {
         return null;
      }
      var _loc6_ = (this.cos * (this.y - r.y) - this.sin * (this.x - r.x)) / _loc3_;
      _loc3_ *= -2;
      var _loc4_ = this.cos - _loc3_ * r.sin;
      var _loc5_ = this.sin + _loc3_ * r.cos;
      _loc3_ = Math.sqrt(_loc4_ * _loc4_ + _loc5_ * _loc5_);
      return new Ray(r.x + _loc6_ * r.cos,r.y + _loc6_ * r.sin,_loc4_ / _loc3_,_loc5_ / _loc3_);
   }
}
