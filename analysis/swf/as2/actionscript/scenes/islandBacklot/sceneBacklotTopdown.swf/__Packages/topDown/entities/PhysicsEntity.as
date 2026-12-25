class topDown.entities.PhysicsEntity extends topDown.entities.Entity
{
   var I;
   var cos;
   var geom;
   var hitRound;
   var inst;
   var mass;
   var omega;
   var sin;
   var theta;
   var visible;
   var vx;
   var vy;
   var x;
   var y;
   static var baseDrag = 0.94;
   var drag = 0.94;
   function PhysicsEntity(nx, ny, angle, g, m)
   {
      super(nx,ny,angle,g);
      this.cos = Math.cos(angle);
      this.sin = Math.sin(angle);
      this.vx = this.vy = this.omega = 0;
      this.hitRound = 0;
      if(g instanceof topDown.euclid.Circle)
      {
         this.I = g.getMoment();
      }
      else
      {
         this.I = g.getMoment() * 8;
      }
      this.mass = m;
   }
   function rotate(angle)
   {
      this.theta += angle;
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
      this.geom.orient(this.cos,this.sin);
   }
   function setVelocity(velx, vely)
   {
      this.vx = velx;
      this.vy = vely;
   }
   function update()
   {
      this.geom.x = this.x += this.vx;
      this.geom.y = this.y += this.vy;
      this.vx *= this.drag;
      this.vy *= this.drag;
      if(this.visible == true)
      {
         this.inst._x = this.x;
         this.inst._y = this.y;
         this.inst.swapDepths((this.y * topDown.entities.Entity.View.XMax + this.x) / 2000);
      }
   }
   function doShow()
   {
      this.inst._visible = true;
      this.visible = true;
   }
   function doHide()
   {
      this.inst._visible = this.visible = false;
   }
}
