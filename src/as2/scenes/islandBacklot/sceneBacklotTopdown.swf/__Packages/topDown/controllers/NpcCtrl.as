class topDown.controllers.NpcCtrl
{
   static var SEEK = 1;
   static var FLEE = 2;
   function NpcCtrl(v, t)
   {
      this.vehicle = v;
      this.target = t;
      this.curState = topDown.controllers.NpcCtrl.SEEK;
      this.cur = this.seeker = new topDown.controllers.SeekCtrl(v);
   }
   function getSteering(steering)
   {
      if(this.curState == topDown.controllers.NpcCtrl.FLEE)
      {
         _loc3_ = this.vehicle.x - this.target.x;
         _loc2_ = this.vehicle.y - this.target.y;
         _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         this.seeker.tx = this.vehicle.x + 300 * _loc3_ / _loc4_;
         this.seeker.ty = this.vehicle.y + 300 * _loc2_ / _loc4_;
      }
      else
      {
         this.seeker.tx = this.target.x;
         this.seeker.ty = this.target.y;
      }
      this.cur.getSteering(steering);
   }
   function doSeek()
   {
      this.curState = topDown.controllers.NpcCtrl.SEEK;
   }
   function doFlee()
   {
      this.curState = topDown.controllers.NpcCtrl.FLEE;
   }
}
