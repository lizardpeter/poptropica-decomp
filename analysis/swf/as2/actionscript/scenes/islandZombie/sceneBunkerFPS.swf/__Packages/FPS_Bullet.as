class FPS_Bullet extends FPS_Entity
{
   var active;
   var doDelete;
   var hdepth;
   var hitMask;
   var hitType;
   var mc;
   var oldz;
   var vy;
   var vz;
   var x;
   var y;
   var z;
   static var HitFunc;
   function FPS_Bullet(clip, nx, ny, nz, nvy, nvz)
   {
      super(clip,nx,ny,nz);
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
         HitFunc(this.mc);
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
      if(this.mc._y > _loc2_._y && this.mc._y - _loc2_._y > this.mc._height)
      {
         return false;
      }
      return true;
   }
   function onCollide(e)
   {
      e.onHit(this);
      HitFunc(this.mc);
      this.doDelete();
   }
}
