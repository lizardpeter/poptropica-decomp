class NpcCtrl
{
   var curHit;
   var npc;
   var radius;
   var vx;
   var vy;
   var isPlayer = true;
   function NpcCtrl(mc)
   {
      this.npc = mc;
      mc.checkHits = true;
      this.vx = this.vy = 0;
   }
   function doStart()
   {
      this.npc.action("dizzy");
      this.npc.saveEnter = this.npc.onEnterFrame;
      delete this.npc.onEnterFrame;
      this.radius = this.npc._width / 2;
   }
   function resumeNormal()
   {
      this.npc.onEnterFrame = this.npc.saveEnter;
      delete this.npc.saveEnter;
      this.npc.currentHit = this.curHit;
      this.npc.ground = this.curHit._y;
      this.npc.targetX = this.npc._x;
      this.npc.targetY = this.npc._y;
      this.npc.action("stand");
   }
   function doUpdate()
   {
      if(this.curHit == null)
      {
         this.vy += 1.5;
      }
      else if(this.curHit.speed != null)
      {
         this.npc._x += this.curHit.speed * this.curHit.cos;
      }
      this.npc.swapCharDepths();
      this.npc._x += this.vx;
      this.npc._y += this.vy;
      this.vx *= 0.97;
      this.vy *= 0.97;
   }
   function set _y(n)
   {
      this.npc._y = n;
   }
   function get _y()
   {
      return this.npc._y;
   }
   function set _x(n)
   {
      this.npc._x = n;
   }
   function get _x()
   {
      return this.npc._x;
   }
   function testHit(p)
   {
      var _loc4_ = this.npc._x - p._x;
      if(Math.abs(_loc4_) > p.radius)
      {
         return false;
      }
      var _loc2_ = this.npc._y - (p._y + p.tan * _loc4_);
      if(Math.abs(_loc2_) > 10 && Math.abs(_loc2_) > Math.abs(this.vy))
      {
         return false;
      }
      this.curHit = p;
      this.npc._y -= _loc2_;
      return true;
   }
}
