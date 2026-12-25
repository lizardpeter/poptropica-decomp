class FPS_Entity
{
   var deleted;
   var hdepth;
   var height;
   var mc;
   var x;
   var y;
   var z;
   var hitType = 1;
   var hitMask = 0;
   var active = false;
   function FPS_Entity(clip, nx, ny, nz)
   {
      if(nx == null)
      {
         this.x = 0;
      }
      else
      {
         this.x = nx;
      }
      if(ny == null)
      {
         this.y = 0;
      }
      else
      {
         this.y = ny;
      }
      if(nz == null)
      {
         this.z = 0;
      }
      else
      {
         this.z = nz;
      }
      this.mc = clip;
      this.mc._x = nx;
      this.hdepth = 2;
      this.height = this.mc._height;
   }
   function getClip()
   {
      return this.mc;
   }
   function testHit(e)
   {
      var _loc2_ = e.getClip();
      if(Math.abs(e.x - this.x) > (this.mc._width + _loc2_._width) / 2)
      {
         return false;
      }
      if(Math.abs(e.z - this.z) > this.hdepth + e.hdepth)
      {
         return false;
      }
      if(this.mc._y <= _loc2_._y && _loc2_._y - this.mc._y > _loc2_._height)
      {
         return false;
      }
      if(this.mc._y > _loc2_._y && this.mc._y - _loc2_._y > this.mc._height)
      {
         return false;
      }
      return true;
   }
   function doDelete()
   {
      this.hitType = 0;
      this.mc.removeMovieClip();
      this.deleted = true;
   }
   function doDisplay(sy, scale)
   {
      this.mc._y = sy;
      this.mc._xscale = this.mc._yscale = scale;
   }
   function doScale(scale)
   {
      this.mc._xscale = this.mc._yscale = scale;
   }
   function setLoc(nx, ny, nz)
   {
      this.x = nx;
      this.y = ny;
      this.z = nz;
   }
}
