class WaterSurface extends MovieClip
{
   var onEnterFrame;
   var vx;
   var x0;
   var xf;
   var color = 7519699;
   var d = 0;
   var A = 4;
   var iA = 20;
   var iLambda = 0.015707963267948967;
   var ivx = 7;
   var id = 0;
   var grow = 1;
   var lambda = 0.031415926535897934;
   function WaterSurface()
   {
      super();
   }
   function init(xmin, xmax, amp, vel)
   {
      this.x0 = xmin;
      this.xf = xmax;
      this.A = amp;
      this.vx = vel;
      this.ivx = 0.75 * this.vx;
      this.onEnterFrame = this.doRun;
   }
   function getHeight(x)
   {
      return this.A * Math.sin(this.lambda * (x - this.d)) + this.iA * Math.sin(this.iLambda * (x - this.id));
   }
   function getInfo(x)
   {
      var _loc3_ = this.lambda * (x - this.d);
      var _loc2_ = this.iLambda * (x - this.id);
      return {y:this.A * Math.sin(_loc3_) + this.iA * Math.sin(_loc2_),dy:this.lambda * this.A * Math.cos(_loc3_) + this.iLambda * this.iA * Math.cos(_loc2_)};
   }
   function doRun()
   {
      this.d += this.vx;
      this.id += this.ivx;
      this.iA += this.grow * Math.random();
      if(Math.abs(this.iA) > 40)
      {
         this.iA = 40 * this.iA / Math.abs(this.iA);
      }
      if(Math.random() < 0.01)
      {
         this.grow *= -1;
      }
      this.doDraw();
   }
   function setGrow(n)
   {
      this.grow = n;
   }
   function doScale(s)
   {
      this.A *= s;
      this.iA *= s;
      return Math.abs(this.iA) + Math.abs(this.A);
   }
   function doDraw()
   {
      var _loc3_ = this.A * Math.sin(this.lambda * (x - this.d)) + this.iA * Math.sin(this.iLambda * (x - this.id));
      var _loc2_ = this.x0;
      var _loc4_;
      this.clear();
      this.lineStyle(0,0,0);
      this.beginFill(this.color);
      this.moveTo(_loc2_,_loc3_);
      var x = this.x0 + 10;
      while(x < this.xf)
      {
         _loc4_ = this.A * Math.sin(this.lambda * (x - this.d)) + this.iA * Math.sin(this.iLambda * (x - this.id));
         this.curveTo(_loc2_,_loc3_,(_loc2_ + x) / 2,(_loc3_ + _loc4_) / 2);
         _loc3_ = _loc4_;
         _loc2_ = x;
         x += 20;
      }
      this.lineTo(this.xf,300);
      this.lineTo(this.x0,300);
      this.endFill();
   }
}
