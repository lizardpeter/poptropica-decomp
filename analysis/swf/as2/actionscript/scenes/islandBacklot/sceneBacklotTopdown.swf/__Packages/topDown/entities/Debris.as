class topDown.entities.Debris extends topDown.entities.PhysicsEntity
{
   var active;
   var bitmap;
   var bm_dx;
   var bm_dy;
   var cos;
   var drag;
   var geom;
   var inst;
   var maxAngle;
   var minAngle;
   var omega;
   var sin;
   var theta;
   var visible;
   var vx;
   var vy;
   var x;
   var y;
   static var MAX_ANGLE = 20 * topDown.entities.Entity.RAD_PER_DEG;
   function Debris(nx, ny, angle, g, m, bm, bx, by, a1, a2)
   {
      super(nx,ny,angle,g,m);
      if(a1 != null)
      {
         this.minAngle = a1;
         this.maxAngle = a2;
      }
      else
      {
         this.minAngle = angle - MAX_ANGLE;
         this.maxAngle = angle + MAX_ANGLE;
      }
      this.bitmap = bm;
      this.bm_dx = bx;
      this.bm_dy = by;
   }
   function setBitmap(bm, bx, by)
   {
      this.bitmap = bm;
      this.bm_dx = bx;
      this.bm_dy = by;
   }
   function update()
   {
      super.update();
      if(Math.abs(this.omega) < 0.02 && this.vx * this.vx + this.vy * this.vy < 1)
      {
         this.active = false;
         this.omega = 0;
         this.vx = this.vy = 0;
      }
      else if(this.omega != 0)
      {
         this.omega *= this.drag;
         this.theta += this.omega;
         if(this.theta < -3.141592653589793)
         {
            this.theta += 6.283185307179586;
         }
         else if(this.theta > 3.141592653589793)
         {
            this.theta -= 6.283185307179586;
         }
         if(this.theta < this.minAngle)
         {
            this.theta = this.minAngle;
            this.omega = 0;
         }
         else if(this.theta > this.maxAngle)
         {
            this.theta = this.maxAngle;
            this.omega = 0;
         }
         this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
         this.cos = Math.cos(this.theta);
         this.sin = Math.sin(this.theta);
         this.geom.orient(this.cos,this.sin);
      }
   }
   function doShow()
   {
      var _loc2_;
      if(this.inst == null)
      {
         this.visible = true;
         this.inst = topDown.entities.Entity.View.createClip();
         this.inst._x = this.x;
         this.inst._y = this.y;
         this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
         this.inst.swapDepths((this.y * topDown.entities.Entity.View.XMax + this.x) / 2000);
         _loc2_ = this.inst.createEmptyMovieClip("bmClip",1);
         _loc2_.attachBitmap(this.bitmap,1,null,true);
         _loc2_._x = this.bm_dx;
         _loc2_._y = this.bm_dy;
      }
      else
      {
         this.visible = this.inst._visible = true;
      }
   }
   function doHide()
   {
      this.visible = this.inst._visible = false;
   }
}
