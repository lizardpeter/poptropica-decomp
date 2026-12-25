class RingDraw
{
   var curx;
   var cury;
   var mc;
   var r1;
   var r2;
   static var ALPHA = 20;
   static var LINE_WIDTH = 6;
   var rad_per_arc = 0.7853981633974483;
   function RingDraw(pane)
   {
      this.mc = pane;
      pane.clear();
      this.mc.lineStyle(LINE_WIDTH,0);
   }
   function drawRing(ring)
   {
      this.r1 = ring.getMinRadius();
      this.r2 = ring.getMaxRadius();
      var _loc3_ = ring.getSectors();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.drawSector(_loc3_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function fillRing(ring)
   {
      this.r1 = ring.getMinRadius();
      this.r2 = ring.getMaxRadius();
      var _loc3_ = ring.getSectors();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.mc.beginFill(16777215,ALPHA);
         this.drawSector(_loc3_[_loc2_]);
         this.mc.endFill();
         _loc2_ = _loc2_ + 1;
      }
   }
   function drawSector(s)
   {
      var _loc3_ = Wheel.RAD_PER_DEG * s.minAngle;
      var _loc4_ = Wheel.RAD_PER_DEG * s.maxAngle;
      var _loc2_;
      if(s.walls & Sector.HIGH)
      {
         this.mc.moveTo(this.r2 * Math.cos(_loc4_),this.r2 * Math.sin(_loc4_));
         this.mc.lineTo(this.r1 * Math.cos(_loc4_),this.r1 * Math.sin(_loc4_));
      }
      else if(Wheel.Debug == true)
      {
         this.mc.lineStyle(LINE_WIDTH,0,25);
         this.mc.moveTo(this.r2 * Math.cos(_loc4_),this.r2 * Math.sin(_loc4_));
         this.mc.lineTo(this.r1 * Math.cos(_loc4_),this.r1 * Math.sin(_loc4_));
         this.mc.lineStyle(LINE_WIDTH,0,100);
      }
      if((s.walls & Sector.BOTTOM) == 0)
      {
         return undefined;
      }
      this.curx = this.r2 * Math.cos(_loc3_);
      this.cury = this.r2 * Math.sin(_loc3_);
      this.mc.moveTo(this.curx,this.cury);
      while(_loc3_ < _loc4_)
      {
         _loc2_ = _loc3_ + this.rad_per_arc;
         if(_loc2_ > _loc4_)
         {
            _loc2_ = _loc4_;
         }
         this.drawArc(_loc3_,_loc2_);
         _loc3_ = _loc2_;
      }
   }
   function fillCircle(rmax)
   {
      this.r2 = rmax;
      var _loc3_ = 0;
      var _loc4_ = 6.283185307179586;
      this.curx = this.r2 * Math.cos(_loc3_);
      this.cury = this.r2 * Math.sin(_loc3_);
      this.mc.moveTo(this.curx,this.cury);
      this.mc.lineStyle(LINE_WIDTH,0,25);
      this.mc.beginFill(16777215,ALPHA);
      var _loc2_;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = _loc3_ + this.rad_per_arc;
         if(_loc2_ > _loc4_)
         {
            _loc2_ = _loc4_;
         }
         this.drawArc(_loc3_,_loc2_);
         _loc3_ = _loc2_;
      }
      this.mc.endFill();
      this.mc.lineStyle(LINE_WIDTH,0,100);
   }
   function drawArc(a1, a2)
   {
      var _loc3_ = this.r2 * Math.cos(a2);
      var _loc2_ = this.r2 * Math.sin(a2);
      var _loc4_ = (a1 + a2) / 2;
      var _loc5_ = 2 * this.r2 * Math.cos(_loc4_) - (this.curx + _loc3_) / 2;
      var _loc6_ = 2 * this.r2 * Math.sin(_loc4_) - (this.cury + _loc2_) / 2;
      this.mc.curveTo(_loc5_,_loc6_,_loc3_,_loc2_);
      this.curx = _loc3_;
      this.cury = _loc2_;
   }
}
