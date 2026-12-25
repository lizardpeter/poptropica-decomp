class MeteorMgr
{
   var curState;
   var glows;
   var innerGlow;
   var outerGlow;
   var player;
   var scene;
   var timer;
   var zeus;
   function MeteorMgr(u, s, p)
   {
      this.zeus = u;
      this.scene = s;
      this.player = p;
      this.timer = 0;
      this.outerGlow = new flash.filters.GlowFilter(12124160,0,1,1,2,3,false);
      this.innerGlow = new flash.filters.GlowFilter(16737792,0,1,1,2,3,true);
      this.glows = [this.outerGlow,this.innerGlow];
      this.zeus.filters = this.glows;
      this.zeus.setHittable(10000);
      this.zeus.myChar.action("stomp");
      this.curState = 1;
   }
   function doUpdate()
   {
      if(this.curState == 1)
      {
         this.doGlow();
         return undefined;
      }
      if(this.timer > 0)
      {
         if(this.timer-- % 16 == 0)
         {
            this.scene.makeMeteor();
         }
      }
      else
      {
         this.zeus.powerDone();
      }
   }
   function doGlow()
   {
      this.timer += 0.08;
      if(this.timer >= 3.141592653589793)
      {
         this.curState = 2;
         this.timer = 120;
         this.zeus.setHittable(0);
         this.zeus.pickAction();
         this.zeus.filters = [];
         return undefined;
      }
      var _loc2_ = Math.sin(this.timer);
      this.outerGlow.alpha = this.innerGlow.alpha = 50 + 50 * _loc2_;
      this.outerGlow.blurX = this.outerGlow.blurY = 26 * _loc2_;
      this.innerGlow.blurX = this.innerGlow.blurY = 10 * _loc2_;
      this.zeus.filters = this.glows;
   }
}
