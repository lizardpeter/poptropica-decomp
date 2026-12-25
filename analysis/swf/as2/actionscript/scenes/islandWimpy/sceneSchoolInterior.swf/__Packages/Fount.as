class Fount extends MovieClip
{
   var onEnterFrame;
   var pts;
   var running;
   var timer;
   var user;
   var YMax = 100;
   var lineWidth = 5;
   var outColor = 0;
   var inColor = 16777215;
   var gravity = 1;
   var vx = -2;
   var vy = -10;
   function Fount()
   {
      super();
      this.pts = [];
   }
   function doRun()
   {
      this.running = true;
      this.timer = 0;
      this.pts.length = 0;
      this.pts[0] = {x:-2 + 4 * Math.random(),y:4 * Math.random(),vx:this.vx,vy:this.vy};
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc2_;
      if(this.running == true)
      {
         this.timer += 0.1;
         this.pts.unshift({x:2 * Math.sin(this.timer),y:2 * Math.cos(this.timer),vx:this.vx,vy:this.vy});
      }
      var _loc3_ = this.pts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.x += _loc2_.vx;
         _loc2_.y += _loc2_.vy;
         _loc2_.vy += this.gravity;
         _loc3_ = _loc3_ - 1;
      }
      _loc2_ = this.pts[this.pts.length - 1];
      if(_loc2_.y >= this.YMax)
      {
         this.user.doSplash(this,_loc2_.x,_loc2_.y - _loc2_.vy);
         this.pts.length -= 1;
         if(this.pts.length == 0)
         {
            this.removeMovieClip();
         }
      }
      this.doDraw();
   }
   function doDraw()
   {
      var _loc6_ = this.pts.length;
      var _loc2_ = this.pts[0];
      var _loc4_ = _loc2_.x;
      var _loc3_ = _loc2_.y;
      this.clear();
      this.lineStyle(this.lineWidth,this.outColor);
      this.moveTo(_loc4_,_loc3_);
      var _loc5_ = 1;
      while(_loc5_ < _loc6_)
      {
         _loc2_ = this.pts[_loc5_];
         this.curveTo((_loc2_.x + _loc4_) / 2,(_loc2_.y + _loc3_) / 2,_loc4_,_loc3_);
         _loc4_ = _loc2_.x;
         _loc3_ = _loc2_.y;
         _loc5_ = _loc5_ + 1;
      }
      _loc2_ = this.pts[0];
      _loc4_ = _loc2_.x;
      _loc3_ = _loc2_.y;
      this.lineStyle(this.lineWidth - 1,this.inColor);
      this.moveTo(_loc4_,_loc3_);
      _loc5_ = 1;
      while(_loc5_ < _loc6_)
      {
         _loc2_ = this.pts[_loc5_];
         this.curveTo((_loc2_.x + _loc4_) / 2,(_loc2_.y + _loc3_) / 2,_loc4_,_loc3_);
         _loc4_ = _loc2_.x;
         _loc3_ = _loc2_.y;
         _loc5_ = _loc5_ + 1;
      }
   }
   function doStop()
   {
      this.running = false;
   }
}
