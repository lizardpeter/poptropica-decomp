class HitRect
{
   function HitRect(nx, ny, nz, wide, high, deep) /*: 8 6 5 3 4 2 7 */
   {
      this.x = nx;
      this.y = ny;
      this.z = nz;
      this.hwidth = wide / 2;
      this.height = high;
      this.hdepth = deep / 2;
   }
   function separate(rect)
   {
      var _loc4_ = this.hwidth + rect.hwidth - Math.abs(this.x - rect.x);
      var _loc3_ = this.hdepth + rect.hdepth - Math.abs(this.z - rect.z);
      if(_loc4_ < _loc3_)
      {
         if(this.x > rect.x)
         {
            this.x += _loc4_;
         }
         else
         {
            this.x -= _loc4_;
         }
      }
      else if(this.z > rect.z)
      {
         this.z += _loc3_;
      }
      else
      {
         this.z -= _loc3_;
      }
   }
   function intersects(rect)
   {
      if(Math.abs(rect.x - this.x) > this.hwidth + rect.hwidth)
      {
         return false;
      }
      if(Math.abs(rect.z - this.z) > this.hdepth + rect.hdepth)
      {
         return false;
      }
      if(this.y <= rect.y && rect.y - this.y > rect.height)
      {
         return false;
      }
      else if(this.y > rect.y && this.y - rect.y > this.height)
      {
         return false;
      }
      return true;
   }
   function doScale(s)
   {
      this.hwidth *= s;
      this.hdepth *= s;
      this.height *= s;
   }
   function getDist(px, py, pz) /*: 7 6 5 4 */
   {
      var _loc3_ = 0;
      var _loc2_ = px - this.x;
      if(_loc2_ > this.hwidth)
      {
         _loc2_ -= this.hwidth;
         _loc3_ += _loc2_ * _loc2_;
      }
      else if(_loc2_ < -this.hwidth)
      {
         _loc2_ += this.hwidth;
         _loc3_ += _loc2_ * _loc2_;
      }
      _loc2_ = py - this.y;
      if(_loc2_ > 0)
      {
         _loc3_ += _loc2_ * _loc2_;
      }
      else if(_loc2_ < -this.height)
      {
         _loc2_ += this.height;
         _loc3_ += _loc2_ * _loc2_;
      }
      _loc2_ = pz - this.z;
      if(_loc2_ > this.hdepth)
      {
         _loc2_ -= this.hdepth;
         _loc3_ += _loc2_ * _loc2_;
      }
      else if(_loc2_ < -this.hdepth)
      {
         _loc2_ += this.hdepth;
         _loc3_ += _loc2_ * _loc2_;
      }
      return Math.sqrt(_loc3_);
   }
   function setSize(wide, high, deep) /*: 5 3 2 4 */
   {
      this.hwidth = wide / 2;
      this.height = high;
      this.hdepth = deep / 2;
   }
   function setLoc(nx, ny, nz) /*: 5 4 3 2 */
   {
      this.x = nx;
      this.y = ny;
      this.z = nz;
   }
}
