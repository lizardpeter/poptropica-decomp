class topDown.euclid.Circle extends topDown.euclid.Geometry
{
   function Circle(cx, cy, r) /*: 6 5 4 3 */
   {
      super();
      this.radius = r;
      this.x = cx;
      this.y = cy;
   }
   function testHit(g)
   {
      if(g instanceof topDown.euclid.Rect)
      {
         _loc2_ = g.testCircle(this);
         _loc2_.nx = -_loc2_.nx;
         _loc2_.ny = -_loc2_.ny;
         return _loc2_;
      }
      else if(g instanceof topDown.euclid.Circle)
      {
         return this.testCircle(<topDown.euclid.Circle>(g));
      }
      else
      {
      }
   }
   function getMoment()
   {
      return this.radius * this.radius / 2;
   }
   function getWidth()
   {
      return 2 * this.radius;
   }
   function getHeight()
   {
      return 2 * this.radius;
   }
   function testCircle(c) /*: 9 5 */
   {
      var _loc3_ = c.x - this.x;
      var _loc2_ = c.y - this.y;
      var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      if(_loc4_ > this.radius + c.radius)
      {
         return null;
      }
      _loc3_ /= _loc4_;
      _loc2_ /= _loc4_;
      return {x: this.x + this.radius * _loc3_, y: this.y + this.radius * _loc2_, nx: _loc3_, ny: _loc2_, s: this.radius + c.radius - _loc4_};
   }
   function closestPt(px, py) /*: 7 6 5 */
   {
      var _loc4_ = px - this.x;
      var _loc3_ = py - this.y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ == 0)
      {
         _loc2_ = this.radius;
      }
      return {x: this.x + this.radius * _loc4_ / _loc2_, y: this.y + this.radius * _loc3_ / _loc2_};
   }
   function containsPt(px, py) /*: 6 5 4 */
   {
      var _loc3_ = px - this.x;
      var _loc2_ = py - this.y;
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ <= this.radius * this.radius)
      {
         return true;
      }
      return false;
   }
   function scale(s)
   {
      this.radius *= s;
   }
   function translate(tx, ty) /*: 4 3 2 */
   {
      this.x += tx;
      this.y += ty;
   }
}
