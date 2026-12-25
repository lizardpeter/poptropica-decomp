class topDown.entities.Vehicle extends topDown.entities.PhysicsEntity
{
   var maxAccel = 1;
   var maxTurn = 0.1;
   function Vehicle(nx, ny, angle, g, m) /*: 10 8 6 7 9 5 */
   {
      super(nx, ny, angle, g, m);
      this.steering = {accel: 0, turning: 0};
   }
   function update()
   {
      this.geom.x = this.x += this.vx;
      this.geom.y = this.y += this.vy;
      this.vx *= this.drag;
      this.vy *= this.drag;
      var _loc2_ = 0.3 * (this.vx * this.sin - this.vy * this.cos);
      this.vx -= _loc2_ * this.sin;
      this.vy += _loc2_ * this.cos;
      if(this.visible == true)
      {
         this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
         this.inst._x = this.x;
         this.inst._y = this.y;
         this.inst.swapDepths((this.y * topDown.entities.Entity.View.XMax + this.x) / 2000);
      }
   }
}
