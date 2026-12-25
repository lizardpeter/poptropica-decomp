class HealMgr
{
   var puffMgr;
   var timer;
   var zeus;
   function HealMgr(z, puffer)
   {
      this.zeus = z;
      this.puffMgr = puffer;
      this.timer = 0;
      this.zeus.myChar.action("score");
      this.zeus.setHittable(10000);
   }
   function doUpdate()
   {
      if(this.timer++ > 93)
      {
         this.zeus.setHittable(0);
         this.zeus.powerDone(true);
         return undefined;
      }
      if(Math.random() > 0.1)
      {
         return undefined;
      }
      var _loc2_ = 6.283185307179586 * Math.random();
      var _loc4_ = Math.cos(_loc2_);
      var _loc3_ = Math.sin(_loc2_);
      this.puffMgr.spawnPuff(this.zeus._x + 160 * _loc4_,this.zeus._y + 160 * _loc3_,-10 * _loc4_,-10 * _loc3_);
   }
}
