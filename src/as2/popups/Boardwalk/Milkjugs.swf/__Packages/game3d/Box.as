class game3d.Box
{
   static var TOP = 1;
   static var BOTTOM = 2;
   static var LEFT = 4;
   static var RIGHT = 8;
   static var BACK = 16;
   static var FRONT = 32;
   function Box(x0, x1, y0, y1, z0, z1) /*: 8 7 5 6 3 4 2 */
   {
      this.xmin = x0;
      this.xmax = x1;
      this.ymin = y0;
      this.ymax = y1;
      this.zmin = z0;
      this.zmax = z1;
   }
   function constrain(e)
   {
      var _loc3_ = e.vel;
      var _loc4_ = e.pos;
      var _loc5_ = 0;
      if(_loc3_.x < 0)
      {
         if(_loc4_.x < this.xmin + e.radius)
         {
            _loc3_.x = -e.spring * _loc3_.x;
            _loc4_.x = this.xmin + e.radius;
            _loc5_ |= game3d.Box.LEFT;
         }
      }
      else if(_loc4_.x > this.xmax - e.radius)
      {
         _loc3_.x = -e.spring * _loc3_.x;
         _loc4_.x = this.xmax - e.radius;
         _loc5_ |= game3d.Box.RIGHT;
      }
      if(_loc3_.y < 0)
      {
         if(_loc4_.y < this.ymin + e.radius)
         {
            _loc3_.y = -e.spring * _loc3_.y;
            _loc4_.y = this.ymin + e.radius;
            _loc5_ |= game3d.Box.TOP;
         }
      }
      else if(_loc4_.y > this.ymax - e.radius)
      {
         _loc3_.y = -e.spring * _loc3_.y;
         _loc4_.y = this.ymax - e.radius;
         _loc5_ |= game3d.Box.BOTTOM;
      }
      if(_loc3_.z < 0)
      {
         if(_loc4_.z < this.zmin + e.radius)
         {
            _loc3_.z = -e.spring * _loc3_.z;
            _loc4_.z = this.zmin + e.radius;
            _loc5_ |= game3d.Box.FRONT;
         }
      }
      else if(_loc4_.z > this.zmax - e.radius)
      {
         _loc3_.z = -e.spring * _loc3_.z;
         _loc4_.z = this.zmax - e.radius;
         _loc5_ |= game3d.Box.BACK;
      }
      return _loc5_;
   }
   function set(x0, x1, y0, y1, z0, z1) /*: 8 7 5 6 3 4 2 */
   {
      this.xmin = x0;
      this.xmax = x1;
      this.ymin = y0;
      this.ymax = y1;
      this.zmin = z0;
      this.zmax = z1;
   }
}
