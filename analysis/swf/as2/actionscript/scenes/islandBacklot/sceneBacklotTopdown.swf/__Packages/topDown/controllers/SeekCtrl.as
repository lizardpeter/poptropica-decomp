class topDown.controllers.SeekCtrl
{
   var tx;
   var ty;
   var vehicle;
   var minDist = 20;
   var slowDist = 160;
   function SeekCtrl(v)
   {
      this.vehicle = v;
      this.tx = v.x;
      this.ty = v.y;
   }
   function getSteering(steering)
   {
      var _loc4_ = this.tx - this.vehicle.x;
      var _loc3_ = this.ty - this.vehicle.y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ < this.slowDist)
      {
         if(_loc2_ < this.minDist)
         {
            steering.accel = 0;
            steering.turning = 0;
         }
         else
         {
            steering.accel = (_loc2_ / 16 - Math.sqrt(this.vehicle.vx * this.vehicle.vx + this.vehicle.vy * this.vehicle.vy)) / 10;
            steering.turning = (this.vehicle.cos * _loc3_ - this.vehicle.sin * _loc4_) / _loc2_;
         }
      }
      else
      {
         steering.accel = this.vehicle.maxAccel;
         steering.turning = (this.vehicle.cos * _loc3_ - this.vehicle.sin * _loc4_) / _loc2_;
      }
   }
}
