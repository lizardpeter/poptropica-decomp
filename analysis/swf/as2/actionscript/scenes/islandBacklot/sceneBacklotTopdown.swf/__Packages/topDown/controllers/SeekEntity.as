class topDown.controllers.SeekEntity
{
   var onArrive;
   var target;
   var vehicle;
   var minDist = 70;
   var slowDist = 160;
   function SeekEntity(v)
   {
      this.vehicle = v;
   }
   function getSteering(steering)
   {
      var _loc4_ = this.target.x - this.vehicle.x;
      var _loc3_ = this.target.y - this.vehicle.y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ < this.slowDist)
      {
         if(_loc2_ < this.minDist)
         {
            steering.accel = 0;
            steering.turning = 0;
            this.onArrive(this.target);
         }
         else
         {
            steering.accel = (_loc2_ / 10 - Math.sqrt(this.vehicle.vx * this.vehicle.vx + this.vehicle.vy * this.vehicle.vy)) / 8;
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
