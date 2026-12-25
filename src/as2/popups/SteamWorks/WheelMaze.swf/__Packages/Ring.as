class Ring
{
   static var MIN_WALL_DIST = 4;
   static var WALL_WIDTH = 8;
   function Ring(max_r, min_r, ind) /*: 5 3 2 4 */
   {
      this.id = ind;
      this.rmax = max_r;
      this.rmin = min_r;
      this.curAngle = 0;
      this.omega = 0;
      this.sectors = [];
   }
   function makeEmpty()
   {
      this.sectors = [new Sector(0, 360, Sector.BOTTOM)];
   }
   function decode(enc)
   {
      var _loc5_ = enc.split("|");
      var _loc4_ = _loc5_.length;
      this.sectors.length = _loc4_;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = _loc5_[_loc2_].split(":");
         this.sectors[_loc2_] = new Sector(Number(_loc3_[0]), Number(_loc3_[1]), Number(_loc3_[2]));
      }
   }
   function removeArc(theta, r)
   {
      if(this.rmax - r < Ring.MIN_WALL_DIST)
      {
         _loc2_ = this.getSectorAt(theta);
         _loc2_.walls &= Sector.BOTTOM ^ 4294967295.0;
      }
   }
   function removeWall(theta)
   {
      var _loc3_ = this.getSectorIndex(theta);
      var _loc4_ = _loc3_;
      var _loc2_ = this.sectors[_loc3_];
      var _loc5_ = undefined;
      if(theta - _loc2_.minAngle < Ring.MIN_WALL_DIST)
      {
         _loc5_ = _loc2_;
         if(--_loc4_ < 0)
         {
            _loc4_ = this.sectors.length - 1;
         }
         _loc2_ = this.sectors[_loc4_];
      }
      else if(_loc2_.maxAngle - theta < Ring.MIN_WALL_DIST)
      {
         if(++_loc3_ >= this.sectors.length)
         {
            _loc3_ = 0;
         }
         _loc5_ = this.sectors[_loc3_];
      }
      else
      {
         return false;
      }
      _loc5_.walls &= Sector.LOW ^ 4294967295.0;
      _loc2_.walls &= Sector.HIGH ^ 4294967295.0;
      if((_loc2_.walls & Sector.BOTTOM) == (_loc5_.walls & Sector.BOTTOM))
      {
         this.mergeSector(_loc4_);
      }
      return true;
   }
   function makeArc(theta)
   {
      var _loc2_ = this.getSectorAt(theta);
      _loc2_.walls |= Sector.BOTTOM;
   }
   function makeWall(theta)
   {
      var _loc2_ = this.getSectorIndex(theta);
      var _loc3_ = this.sectors[_loc2_];
      var _loc4_ = undefined;
      if(theta - _loc3_.minAngle < Ring.MIN_WALL_DIST)
      {
         _loc4_ = _loc3_;
         if(--_loc2_ < 0)
         {
            _loc2_ = this.sectors.length - 1;
         }
         _loc3_ = this.sectors[_loc2_];
      }
      else if(_loc3_.maxAngle - theta < Ring.MIN_WALL_DIST)
      {
         if(++_loc2_ >= this.sectors.length)
         {
            _loc2_ = 0;
         }
         _loc4_ = this.sectors[_loc2_];
      }
      else
      {
         _loc4_ = this.splitSector(theta);
      }
      _loc4_.walls |= Sector.LOW;
      _loc3_.walls |= Sector.HIGH;
   }
   function splitSector(theta)
   {
      var _loc5_ = this.getSectorIndex(theta);
      var _loc2_ = this.sectors[_loc5_];
      if(theta - _loc2_.minAngle < Ring.MIN_WALL_DIST || _loc2_.maxAngle - theta < Ring.MIN_WALL_DIST)
      {
         return;
      }
      var _loc4_ = new Sector(theta, _loc2_.maxAngle, _loc2_.walls & (Sector.LOW ^ 4294967295.0));
      _loc2_.maxAngle = theta;
      _loc2_.walls &= Sector.HIGH ^ 4294967295.0;
      this.sectors.splice(_loc5_ + 1, 0, _loc4_);
      return _loc4_;
   }
   function mergeSector(i)
   {
      if(i >= this.sectors.length - 1)
      {
         return;
      }
      var _loc2_ = this.sectors[i];
      var _loc3_ = this.sectors[i + 1];
      _loc2_.maxAngle = _loc3_.maxAngle;
      _loc2_.walls = _loc2_.walls & Sector.LOW | _loc2_.walls & Sector.BOTTOM | _loc3_.walls & Sector.HIGH;
      this.sectors.splice(i + 1, 1);
   }
   function getSectorIndex(theta)
   {
      for(var _loc2_ = 0; this.sectors[_loc2_].maxAngle < theta; _loc2_++)
      {
      }
      return _loc2_;
   }
   function getSectorAt(theta)
   {
      for(var _loc2_ = 0; this.sectors[_loc2_].maxAngle < theta; _loc2_++)
      {
      }
      return this.sectors[_loc2_];
   }
   function encode()
   {
      var _loc3_ = undefined;
      var _loc4_ = "";
      for(var _loc2_ = 0; _loc2_ < this.sectors.length; _loc2_++)
      {
         _loc3_ = this.sectors[_loc2_];
         if(_loc2_ != 0)
         {
            _loc4_ += "|";
         }
         _loc4_ += _loc3_.minAngle + ":" + _loc3_.maxAngle + ":" + _loc3_.walls;
      }
      return _loc4_;
   }
   function getSectors()
   {
      return this.sectors;
   }
   function getMaxRadius()
   {
      return this.rmax;
   }
   function getMinRadius()
   {
      return this.rmin;
   }
}
