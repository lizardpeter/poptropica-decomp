class Rope extends MovieClip
{
   var bot;
   var len;
   var onEnterFrame;
   var pane;
   var pts;
   var seg_len;
   var top;
   var x_accel = -5;
   var y_accel = -4;
   var tension = 0.8;
   var up_tension = 0.8;
   var myWidth = 2;
   var myColor = 0;
   var damp = 0.9;
   function Rope()
   {
      super();
      this.pane = this.createEmptyMovieClip("pane",1);
   }
   function init(num_pts, size, x0, y0)
   {
      this.seg_len = size / (num_pts - 1);
      this.len = num_pts;
      this.pts = new Array(num_pts);
      if(x0 == null)
      {
         x0 = 0;
         y0 = 0;
      }
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < num_pts)
      {
         _loc2_ = {x:x0,y:y0 + _loc3_ * this.seg_len,vx:0,vy:0};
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
      var _loc7_;
      var _loc3_ = this.pts[0];
      var _loc2_;
      var _loc8_;
      this.movePts();
      var _loc6_ = 1;
      while(_loc6_ < this.len)
      {
         _loc2_ = this.pts[_loc6_];
         _loc5_ = _loc3_.x - _loc2_.x;
         _loc4_ = _loc3_.y - _loc2_.y;
         _loc7_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         if(_loc7_ != 0)
         {
            _loc5_ /= _loc7_;
            _loc4_ /= _loc7_;
         }
         _loc2_.vx += this.up_tension * _loc5_;
         _loc2_.vy += this.up_tension * _loc4_;
         _loc3_.vx -= _loc5_ * this.tension;
         _loc3_.vy -= _loc4_ * this.tension;
         _loc2_.vy += this.y_accel;
         _loc2_.vx += this.x_accel;
         _loc2_.x = _loc3_.x - this.seg_len * _loc5_;
         _loc2_.y = _loc3_.y - this.seg_len * _loc4_;
         _loc3_ = _loc2_;
         _loc6_ = _loc6_ + 1;
      }
      this.doDraw();
   }
   function movePts()
   {
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < this.len)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.vx *= this.damp;
         _loc2_.vy *= this.damp;
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         _loc3_ = _loc3_ + 1;
      }
   }
   function doWire()
   {
      var _loc3_ = this.pts[0];
      this.pane.clear();
      this.pane.lineStyle(this.myWidth,this.myColor);
      this.pane.moveTo(_loc3_.x,_loc3_.y);
      var _loc2_ = 1;
      while(_loc2_ < this.len)
      {
         _loc3_ = this.pts[_loc2_];
         this.pane.lineTo(_loc3_.x,_loc3_.y);
         _loc2_ += 1;
      }
   }
   function doDraw()
   {
      var _loc3_ = this.pts[0];
      var _loc4_;
      this.pane.clear();
      this.pane.lineStyle(this.myWidth,this.myColor);
      this.pane.moveTo(_loc3_.x,_loc3_.y);
      var _loc5_ = this.len - 1;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.pts[_loc2_];
         _loc4_ = this.pts[_loc2_ + 1];
         this.pane.curveTo(_loc3_.x,_loc3_.y,(_loc3_.x + _loc4_.x) / 2,(_loc3_.y + _loc4_.y) / 2);
         _loc2_ += 1;
      }
      this.pane.lineTo(_loc4_.x,_loc4_.y);
   }
   function getTopDir()
   {
      var _loc2_ = this.pts[1];
      if(_loc2_ == null)
      {
         return {dx:0,dy:0};
      }
      return {dx:this.top.x - _loc2_.x,dy:this.top.x - _loc2_.y};
   }
   function getBotDir()
   {
      var _loc2_ = this.pts[this.len - 2];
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
   function getSegLen()
   {
      return this.seg_len;
   }
   function flipY()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.len)
      {
         this.pts[_loc2_].y *= -1;
         _loc2_ = _loc2_ + 1;
      }
   }
}
