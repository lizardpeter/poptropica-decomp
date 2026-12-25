class FPS_Bullet extends FPS_Entity
{
   function FPS_Bullet(clip, nx, ny, nz, nvy, nvz) /*: 9 3 8 7 6 5 4 */
   {
      super(clip, nx, ny, nz);
      this.hitType = 4;
      this.hitMask = 3;
      this.vy = nvy;
      this.vz = nvz;
      this.active = true;
   }
   function doUpdate()
   {
      this.oldz = this.z;
      this.y += this.vy;
      this.z += this.vz;
      if(this.z >= FPS_World.Bounds.zmax)
      {
         FPS_Bullet.HitFunc(this.mc);
         this.doDelete();
      }
   }
   function testHit(e)
   {
      var _loc2_ = e.getClip();
      if(Math.abs(e.x - this.x) > (this.mc._width + _loc2_._width) / 2)
      {
         return false;
      }
      if(e.z < this.oldz - this.hdepth || e.z > this.z + this.hdepth)
      {
         return false;
      }
      if(this.mc._y <= _loc2_._y && _loc2_._y - this.mc._y > _loc2_._height)
      {
         return false;
      }
      else if(this.mc._y > _loc2_._y && this.mc._y - _loc2_._y > this.mc._height)
      {
         return false;
      }
      return true;
   }
   function onCollide(e)
   {
      e.onHit(this);
      FPS_Bullet.HitFunc(this.mc);
      this.doDelete();
   }
}
