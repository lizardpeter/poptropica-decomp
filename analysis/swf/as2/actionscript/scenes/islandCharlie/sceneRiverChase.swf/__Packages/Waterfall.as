class Waterfall extends MovieClip
{
   var onEnterFrame;
   var pts;
   var spawnPt;
   var timer;
   var lineColor = 9530952;
   var fillColor = 9530952;
   var lineAlpha = 100;
   var fillAlpha = 100;
   var waterDepth = 200;
   var waterSpeed = 20;
   var damp = 0.98;
   var pull = 0.025;
   var tideA = 0.1;
   var tideInc = 0.1;
   var count = 0;
   function Waterfall()
   {
      super();
      this.timer = 0;
   }
   function init(lColor, fColor, numPts, lA, fA, speed)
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
         numPts = 12;
      }
      if(lA != null)
      {
         this.lineAlpha = lA;
      }
      if(fA != null)
      {
         this.fillAlpha = fA;
      }
      if(speed != null)
      {
         this.waterSpeed = speed;
      }
      this.createPts(numPts);
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc4_ = this.pts.length;
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.vy = this.damp * (_loc2_.vy + 1);
         _loc2_.vx *= this.damp;
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         _loc3_ = _loc3_ + 1;
      }
      this.count++;
      if(this.count % 3 == 0)
      {
         this.addPt();
      }
      if(_loc2_.y > this.waterDepth)
      {
         this.pts.pop();
      }
      this.doDraw();
      this.timer += this.tideInc;
   }
   function doDraw()
   {
      var _loc5_ = this.pts.length;
      var _loc4_;
      var _loc2_ = {x:0,y:this.spawnPt.y};
      this.clear();
      this.lineStyle(2,this.lineColor,this.lineAlpha);
      this.beginFill(this.fillColor,this.fillAlpha);
      this.moveTo(0,this.waterDepth);
      this.lineTo(0,_loc2_.y);
      var _loc3_ = 0;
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
   function createPts(numPts)
   {
      var _loc2_ = 0;
      var _loc4_;
      var _loc10_ = {x:0,y:0,vx:this.waterSpeed,vy:0};
      this.pts = [_loc10_];
      var _loc3_ = 1;
      while(_loc3_ < numPts)
      {
         _loc4_ = {x:this.waterSpeed * _loc2_,y:0.5 * _loc2_ * _loc2_,vx:this.waterSpeed,vy:_loc2_};
         this.pts[_loc3_] = _loc4_;
         _loc2_ = _loc2_ + 1;
         _loc3_ = _loc3_ + 1;
      }
   }
   function addPt()
   {
      var _loc2_ = {x:0,y:this.spawnPt.y,vx:this.waterSpeed + this.tideA * Math.sin(this.timer),vy:0};
      this.pts.unshift(_loc2_);
   }
   function setSpawnPt(pt)
   {
      this.spawnPt = pt;
   }
   function addTide(A, inc)
   {
      this.tideA = A;
      this.tideInc = inc;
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
