class WaterLine extends MovieClip
{
   var onEnterFrame;
   var pts;
   var timer;
   var lineColor = 7906032;
   var fillColor = 3497896;
   var lineAlpha = 75;
   var fillAlpha = 70;
   var waterDepth = 100;
   var damp = 0.97;
   var pull = 0.025;
   var tideA = 0.1;
   var tideInc = 0.1;
   var tidePhase = 0.15707963267948966;
   function WaterLine()
   {
      super();
      this.timer = 0;
   }
   function init(minX, maxX, lColor, fColor, numPts, lA, fA, amp)
   {
      if(lColor != null)
      {
         this.lineColor = lColor;
      }
      if(fColor != null)
      {
         this.fillColor = fColor;
      }
      if(numPts == null)
      {
         numPts = Math.ceil((maxX - minX) / 50);
      }
      if(lA != null)
      {
         this.lineAlpha = lA;
      }
      if(fA != null)
      {
         this.fillAlpha = fA;
      }
      if(amp == null)
      {
         amp = 0;
      }
      var _loc11_ = (maxX - minX) / (numPts - 1);
      var _loc4_ = minX;
      this.pts = new Array(numPts);
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < numPts)
      {
         _loc3_ = {x:_loc4_,y:- amp + 2 * amp * Math.random(),vy:0,ay:0};
         _loc3_.ly = _loc3_.y;
         this.pts[_loc2_] = _loc3_;
         _loc4_ += _loc11_;
         _loc2_ = _loc2_ + 1;
      }
      this.pts[0].y = this.pts[0].ly = this.pts[this.pts.length - 1].y = this.pts[this.pts.length - 1].ly = 0;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc6_ = this.pts.length;
      var _loc4_ = this.pts[_loc6_ - 1];
      var _loc2_ = this.pts[_loc6_ - 2];
      var _loc5_ = this.pts[_loc6_ - 3];
      _loc4_.ly = _loc4_.y;
      _loc4_.ay = this.pull * (_loc2_.y - _loc4_.y - _loc4_.y);
      _loc4_.vy = this.damp * (_loc4_.vy + _loc4_.ay + this.tideA * Math.sin(this.timer + (_loc6_ - 2) * this.tidePhase));
      _loc4_.y += _loc4_.vy;
      var _loc3_ = _loc6_ - 3;
      while(_loc3_ >= 0)
      {
         _loc5_ = this.pts[_loc3_];
         _loc2_.ly = _loc2_.y;
         _loc2_.ay = this.pull * (_loc4_.ly - _loc2_.y + (_loc5_.ly - _loc2_.y) - _loc2_.y);
         _loc2_.vy = this.damp * (_loc2_.vy + _loc2_.ay + this.tideA * Math.sin(this.timer + _loc3_ * this.tidePhase));
         _loc2_.y += _loc2_.vy;
         _loc4_ = _loc2_;
         _loc2_ = _loc5_;
         _loc3_ = _loc3_ - 1;
      }
      _loc2_.ly = _loc2_.y;
      _loc2_.ay = this.pull * (_loc4_.ly - _loc2_.y - _loc2_.y);
      _loc2_.vy = this.damp * (_loc2_.vy + _loc2_.ay + this.tideA * Math.sin(this.timer - this.tidePhase));
      _loc2_.y += _loc2_.vy;
      this.doDraw();
      this.timer += this.tideInc;
   }
   function doDraw()
   {
      var _loc5_ = this.pts.length;
      var _loc4_;
      var _loc2_ = this.pts[0];
      this.clear();
      this.lineStyle(4,this.lineColor,this.lineAlpha);
      this.beginFill(this.fillColor,this.fillAlpha);
      this.moveTo(_loc2_.x,this.waterDepth);
      this.lineTo(_loc2_.x,_loc2_.y);
      var _loc3_ = 1;
      while(_loc3_ < _loc5_)
      {
         _loc4_ = this.pts[_loc3_];
         this.curveTo(_loc2_.x,_loc2_.y,(_loc2_.x + _loc4_.x) / 2,(_loc2_.y + _loc4_.y) / 2);
         _loc2_ = _loc4_;
         _loc3_ = _loc3_ + 1;
      }
      this.lineTo(_loc4_.x,_loc4_.y);
      this.lineTo(_loc4_.x,this.waterDepth);
      this.endFill();
   }
   function doImpulse(x, force, fade)
   {
      if(fade == null)
      {
         fade = 0.6;
      }
      var _loc5_ = this.pts.length;
      var _loc3_ = Math.round(_loc5_ * (x - this.pts[0].x) / (this.pts[_loc5_ - 1].x - this.pts[0].x));
      if(_loc3_ < 0)
      {
         _loc3_ = 0;
      }
      else if(_loc3_ >= _loc5_)
      {
         _loc3_ = _loc5_ - 1;
      }
      this.pts[_loc3_].vy += force;
      force *= fade;
      var _loc4_ = _loc3_ - 1;
      _loc3_ = _loc3_ + 1;
      while(force > 0.5)
      {
         if(_loc4_ >= 0)
         {
            this.pts[_loc4_].vy += force;
         }
         if(_loc3_ < _loc5_)
         {
            this.pts[_loc3_].vy += force;
         }
         force *= fade;
      }
   }
   function addTide(A, inc, phase)
   {
      if(A != null)
      {
         this.tideA = A;
      }
      if(inc != null)
      {
         this.tideInc = inc;
      }
      if(phase != null)
      {
         this.tidePhase = phase;
      }
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function setLineColor(c)
   {
      this.lineColor = c;
   }
   function getLastPt()
   {
      return this.pts[this.pts.length - 1];
   }
   function setFillColor(c)
   {
      this.fillColor = c;
   }
   function setLineAlpha(a)
   {
      this.lineAlpha = a;
   }
   function setFillAlpha(a)
   {
      this.fillAlpha = a;
   }
}
