class SpringRope extends MovieClip
{
   var N;
   var bg;
   var bot;
   var curLen;
   var onEnterFrame;
   var pane;
   var pts;
   var regLen;
   var seg_len;
   var top;
   var x_accel = 0;
   var y_accel = 1;
   var myWidth = 3;
   var myColor = 0;
   var damp = 0.8;
   function SpringRope()
   {
      super();
      this.pane = this.createEmptyMovieClip("pane",2);
      this.bg = this.createEmptyMovieClip("bg",1);
   }
   function init(num_pts, size, rad)
   {
      this.curLen = this.regLen = size;
      this.seg_len = size / (num_pts - 1);
      this.N = num_pts;
      this.pts = new Array(num_pts);
      var _loc10_ = this.seg_len * Math.cos(rad);
      var _loc9_ = this.seg_len * Math.sin(rad);
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < num_pts)
      {
         _loc2_ = {x:_loc3_ * _loc10_,y:_loc3_ * _loc9_,vx:0,vy:0};
         _loc2_.tx = _loc2_.bx = _loc2_.x;
         _loc2_.ty = _loc2_.by = _loc2_.y;
         this.pts[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
      this.top = this.pts[0];
      this.bot = this.pts[num_pts - 1];
      this.doDraw();
   }
   function doStart()
   {
      this.onEnterFrame = this.doRun;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doRun()
   {
      var _loc5_;
      var _loc4_;
      var _loc2_;
      var _loc6_ = this.pts[0];
      var _loc3_;
      this.movePts();
      _loc6_.vx += this.x_accel;
      _loc6_.vy += this.y_accel;
      this.curLen = 0;
      var _loc7_ = 1;
      while(_loc7_ < this.N)
      {
         _loc3_ = this.pts[_loc7_];
         _loc5_ = _loc6_.x - _loc3_.x;
         _loc4_ = _loc6_.y - _loc3_.y;
         _loc2_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         this.curLen += _loc2_;
         if(_loc2_ != 0)
         {
            _loc5_ /= _loc2_;
            _loc4_ /= _loc2_;
         }
         _loc2_ -= this.seg_len;
         _loc3_.vx += 0.8 * _loc5_ * _loc2_;
         _loc3_.vy += 0.8 * _loc4_ * _loc2_;
         _loc6_.vx += -0.8 * _loc5_ * _loc2_;
         _loc6_.vy += -0.8 * _loc4_ * _loc2_;
         _loc3_.vx += this.x_accel;
         _loc3_.vy += this.y_accel;
         _loc6_ = _loc3_;
         _loc7_ = _loc7_ + 1;
      }
   }
   function snapTo(i)
   {
      var _loc3_ = this.pts[i];
      var _loc2_;
      var _loc5_;
      var _loc4_;
      var _loc6_;
      var _loc7_ = i;
      while((_loc7_ = _loc7_ + 1) < this.N)
      {
         _loc2_ = this.pts[_loc7_];
         _loc5_ = _loc2_.x - _loc3_.x;
         _loc4_ = _loc2_.y - _loc3_.y;
         _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         if(_loc6_ != 0)
         {
            _loc5_ /= _loc6_;
            _loc4_ /= _loc6_;
            _loc2_.x = _loc3_.x + this.seg_len * _loc5_;
            _loc2_.y = _loc3_.y + this.seg_len * _loc4_;
            _loc3_ = _loc2_;
         }
      }
      _loc7_ = i;
      while((_loc7_ = _loc7_ - 1) >= 0)
      {
         _loc2_ = this.pts[_loc7_];
         _loc5_ = _loc2_.x - _loc3_.x;
         _loc4_ = _loc2_.y - _loc3_.y;
         _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         if(_loc6_ != 0)
         {
            _loc5_ /= _loc6_;
            _loc4_ /= _loc6_;
            _loc2_.x = _loc3_.x + this.seg_len * _loc5_;
            _loc2_.y = _loc3_.y + this.seg_len * _loc4_;
            _loc3_ = _loc2_;
         }
      }
   }
   function doForce(fx, fy)
   {
      var _loc6_ = this.pts[0];
      var _loc2_;
      var _loc4_;
      var _loc3_;
      var _loc7_;
      var _loc8_ = Math.sqrt(fx * fx + fy * fy);
      var _loc5_ = 1;
      while(_loc5_ < this.N)
      {
         _loc2_ = this.pts[_loc5_];
         _loc4_ = _loc6_.x - _loc2_.x;
         _loc3_ = _loc6_.y - _loc2_.y;
         _loc7_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
         _loc4_ /= _loc7_;
         _loc3_ /= _loc7_;
         _loc2_.vx += _loc8_ * _loc4_;
         _loc2_.vy += _loc8_ * _loc3_;
         _loc6_ = _loc2_;
         _loc5_ = _loc5_ + 1;
      }
   }
   function movePts()
   {
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < this.N)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         _loc2_.vx *= this.damp;
         _loc2_.vy *= this.damp;
         _loc3_ = _loc3_ + 1;
      }
   }
   function doDraw()
   {
      var _loc2_ = this.pts[0];
      var _loc4_;
      this.pane.clear();
      this.pane.lineStyle(this.myWidth,this.myColor);
      this.pane.moveTo(_loc2_.x,_loc2_.y);
      this.bg.clear();
      this.bg.lineStyle(this.myWidth + 2,10390605);
      this.bg.moveTo(_loc2_.x,_loc2_.y);
      var _loc5_;
      var _loc6_;
      var _loc7_ = this.N - 1;
      var _loc3_ = 0;
      while(_loc3_ < _loc7_)
      {
         _loc2_ = this.pts[_loc3_];
         _loc4_ = this.pts[_loc3_ + 1];
         _loc5_ = (_loc2_.x + _loc4_.x) / 2;
         _loc6_ = (_loc2_.y + _loc4_.y) / 2;
         this.pane.curveTo(_loc2_.x,_loc2_.y,_loc5_,_loc6_);
         this.bg.curveTo(_loc2_.x,_loc2_.y,_loc5_,_loc6_);
         _loc3_ += 1;
      }
      this.pane.lineTo(_loc4_.x,_loc4_.y);
      this.bg.lineTo(_loc4_.x,_loc4_.y);
   }
   function getTopDir()
   {
      var _loc2_ = this.pts[1];
      if(_loc2_ == null)
      {
         return {dx:0,dy:0};
      }
      return {dx:this.top.x - _loc2_.x,dy:this.top.y - _loc2_.y};
   }
   function getBotDir()
   {
      var _loc2_ = this.pts[this.N - 2];
      if(_loc2_ == null)
      {
         return {dx:0,dy:0};
      }
      return {dx:this.bot.x - _loc2_.x,dy:this.bot.y - _loc2_.y};
   }
   function getPoint(i)
   {
      return this.pts[i];
   }
   function setRopeLen(size)
   {
      this.regLen = size;
      this.seg_len = size / (this.N - 1);
   }
   function getSegLen()
   {
      return this.seg_len;
   }
   function flipY()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.N)
      {
         this.pts[_loc2_].y *= -1;
         _loc2_ = _loc2_ + 1;
      }
   }
}
