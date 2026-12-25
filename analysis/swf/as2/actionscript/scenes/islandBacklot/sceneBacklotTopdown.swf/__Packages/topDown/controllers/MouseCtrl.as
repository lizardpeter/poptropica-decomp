class topDown.controllers.MouseCtrl
{
   var mouseClip;
   var pedalDown;
   var vehicle;
   function MouseCtrl(v, mouse)
   {
      this.vehicle = v;
      this.mouseClip = mouse;
      this.pedalDown = false;
   }
   function doPress()
   {
      this.pedalDown = true;
   }
   function doRelease()
   {
      this.pedalDown = false;
   }
   function getSteering(steering)
   {
      if(this.pedalDown == false)
      {
         steering.accel = 0;
         steering.angle = 0;
         steering.turning = 0;
         return undefined;
      }
      var _loc3_ = this.mouseClip._xmouse - this.vehicle.x;
      var _loc2_ = this.mouseClip._ymouse - this.vehicle.y;
      var _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      steering.accel = this.vehicle.maxAccel;
      steering.turning = (this.vehicle.cos * _loc2_ - this.vehicle.sin * _loc3_) / _loc5_;
   }
}
