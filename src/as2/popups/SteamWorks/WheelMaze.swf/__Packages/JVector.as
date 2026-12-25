class JVector
{
   function JVector(a, b) /*: 4 3 2 */
   {
      this.x = a;
      this.y = b;
   }
   function init(a, b) /*: 4 3 2 */
   {
      this.x = a;
      this.y = b;
   }
   function getBounce(wall)
   {
      var _loc2_ = wall.getUnit();
      var _loc3_ = 2 * (this.x * _loc2_.x + this.y * _loc2_.y);
      var _loc4_ = -this.x + _loc3_ * _loc2_.x;
      var _loc5_ = -this.y + _loc3_ * _loc2_.y;
      return new JVector(_loc4_, _loc5_);
   }
   function doBounce(wall)
   {
      var _loc2_ = wall.getUnit();
      var _loc3_ = 2 * (this.x * _loc2_.x + this.y * _loc2_.y);
      this.x = -this.x + _loc3_ * _loc2_.x;
      this.y = -this.y + _loc3_ * _loc2_.y;
   }
   function doDampBounce(wall, pDamp, nDamp) /*: 8 6 7 5 */
   {
      var _loc2_ = wall.getUnit();
      var _loc3_ = pDamp * (this.x * _loc2_.x + this.y * _loc2_.y);
      var _loc4_ = nDamp * (this.x * _loc2_.y - _loc2_.x * this.y);
      this.x = _loc3_ * _loc2_.x - _loc4_ * _loc2_.y;
      this.y = _loc3_ * _loc2_.y + _loc4_ * _loc2_.x;
   }
   function getNorm()
   {
      var _loc2_ = Math.sqrt(this.x * this.x + this.y * this.y);
      return new JVector(-this.y / _loc2_, this.x / _loc2_);
   }
   function makeNorm()
   {
      var _loc2_ = Math.sqrt(this.x * this.x + this.y * this.y);
      if(_loc2_ == 0)
      {
         return;
      }
      var _loc3_ = -this.y / _loc2_;
      this.y = this.x / _loc2_;
      this.x = _loc3_;
   }
   function addVector(v)
   {
      this.x += v.x;
      this.y += v.y;
   }
   function getDiff(v)
   {
      return new JVector(this.x - v.x, this.y - v.y);
   }
   function subVector(v)
   {
      this.x -= v.x;
      this.y -= v.y;
   }
   function getSum(v)
   {
      return new JVector(this.x + v.x, this.y + v.y);
   }
   function getAngle(v)
   {
      var _loc5_ = this.x * v.x + this.y * v.y;
      var _loc4_ = Math.sqrt(this.x * this.x + this.y * this.y);
      var _loc3_ = Math.sqrt(v.x * v.x + v.y * v.y);
      if(_loc4_ == 0 || _loc3_ == 0)
      {
         return 0;
      }
      return Math.acos(_loc5_ / (_loc4_ * _loc3_));
   }
   function doScale(s)
   {
      this.x *= s;
      this.y *= s;
   }
   function reverse()
   {
      this.x = -this.x;
      this.y = -this.y;
   }
   function getReverse()
   {
      return new JVector(-this.x, -this.y);
   }
   function getLen()
   {
      return Math.sqrt(this.x * this.x + this.y * this.y);
   }
   function getProj(u)
   {
      var _loc3_ = this.x * u.x + this.y * u.y;
      return new JVector(_loc3_ * u.x, _loc3_ * u.y);
   }
   function dist(v)
   {
      var _loc3_ = this.x - v.x;
      var _loc2_ = this.y - v.y;
      return Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   }
   function lineDist(p1, p2)
   {
      var _loc7_ = this.x - p1.x;
      var _loc5_ = this.y - p1.y;
      p2.x -= p1.x;
      p2.y -= p1.y;
      p2.makeNorm();
      var _loc6_ = _loc7_ * p2.x + _loc5_ * p2.y;
      var _loc4_ = _loc7_ - _loc6_ * p2.x;
      var _loc3_ = _loc5_ - _loc6_ * p2.y;
      return Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   }
   function cross(v)
   {
      return this.x * v.y - v.x * this.y;
   }
   function getCross(a, b) /*: 4 3 2 */
   {
      return this.x * b - this.y * a;
   }
   function dot(v)
   {
      return this.x * v.x + this.y * v.y;
   }
   function getDot(a, b) /*: 4 3 2 */
   {
      return this.x * a + this.y * b;
   }
   function getSlope()
   {
      if(this.x == 0)
      {
         return Infinity;
      }
      else
      {
         return this.y / this.x;
      }
   }
   function makeUnit()
   {
      var _loc2_ = Math.sqrt(this.x * this.x + this.y * this.y);
      if(_loc2_ != 0)
      {
         this.x /= _loc2_;
         this.y /= _loc2_;
      }
   }
   function getUnit()
   {
      var _loc2_ = Math.sqrt(this.x * this.x + this.y * this.y);
      if(_loc2_ == 0)
      {
         return new JVector(0, 0);
      }
      return new JVector(this.x / _loc2_, this.y / _loc2_);
   }
}
