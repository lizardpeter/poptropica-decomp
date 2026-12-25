class Tendril extends MovieClip
{
   var a;
   var onEnterFrame;
   var pts;
   var rlen;
   var t;
   static var Group;
   static var THICKNESS = 44;
   static var DEL_THETA = 0.1;
   static var MAX = 0.4;
   static var COLOR = 7317142;
   static var BCOLOR = 2834490;
   function Tendril()
   {
      super();
   }
   function init(num_pts, seg_len, angle, offset)
   {
      this.pts = new Array(num_pts);
      this.rlen = seg_len;
      this.a = angle;
      var _loc7_ = Math.cos(angle);
      var _loc6_ = Math.sin(angle);
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < num_pts)
      {
         _loc3_ = new Object();
         _loc3_.x = seg_len * (_loc2_ + 1) * _loc7_;
         _loc3_.y = seg_len * (_loc2_ + 1) * _loc6_;
         _loc3_.a = angle;
         _loc3_.t = offset - _loc2_;
         this.pts[_loc2_] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
   }
   function run()
   {
      this.t = 0;
      this.onEnterFrame = this.update;
   }
   function getEndPt()
   {
      return this.pts[this.pts.length - 1];
   }
   function update()
   {
      var _loc5_ = this.pts.length - 1;
      var _loc2_ = this.pts[0];
      var _loc4_;
      _loc2_.t += DEL_THETA;
      _loc2_.a = this.a + Math.sin(_loc2_.t);
      _loc2_.x = this.rlen * Math.cos(_loc2_.a);
      _loc2_.y = this.rlen * Math.sin(_loc2_.a);
      var _loc3_ = 1;
      while(_loc3_ <= _loc5_)
      {
         _loc4_ = _loc2_;
         _loc2_ = this.pts[_loc3_];
         _loc2_.t += DEL_THETA;
         _loc2_.a = this.a + MAX * Math.sin(_loc2_.t);
         _loc2_.x = _loc4_.x + this.rlen * Math.cos(_loc2_.a);
         _loc2_.y = _loc4_.y + this.rlen * Math.sin(_loc2_.a);
         _loc3_ = _loc3_ + 1;
      }
      this.doDraw();
   }
   function doDraw()
   {
      var _loc5_ = this.pts.length - 1;
      var _loc2_;
      var _loc3_ = this.pts[0];
      this.clear();
      this.lineStyle(THICKNESS + 5,BCOLOR);
      this.moveTo(0,0);
      var _loc4_ = 0;
      while(_loc4_ < _loc5_)
      {
         _loc2_ = _loc3_;
         _loc3_ = this.pts[_loc4_ + 1];
         this.curveTo(_loc2_.x,_loc2_.y,(_loc2_.x + _loc3_.x) / 2,(_loc2_.y + _loc3_.y) / 2);
         _loc4_ = _loc4_ + 1;
      }
      this.lineTo(_loc3_.x,_loc3_.y);
      _loc3_ = this.pts[0];
      this.lineStyle(THICKNESS,COLOR);
      this.moveTo(0,0);
      _loc4_ = 0;
      while(_loc4_ < _loc5_)
      {
         _loc2_ = _loc3_;
         _loc3_ = this.pts[_loc4_ + 1];
         this.curveTo(_loc2_.x,_loc2_.y,(_loc2_.x + _loc3_.x) / 2,(_loc2_.y + _loc3_.y) / 2);
         _loc4_ = _loc4_ + 1;
      }
      this.lineTo(_loc3_.x,_loc3_.y);
   }
   function seekTo(x, y)
   {
      var _loc3_ = this.pts.length;
      var _loc5_ = (x - this._x) / _loc3_;
      var _loc4_ = (y - this._y) / _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.pts[_loc2_].gx = (_loc2_ + 1) * _loc5_;
         this.pts[_loc2_].gy = (_loc2_ + 1) * _loc4_;
         _loc2_ = _loc2_ + 1;
      }
      this.t = 0;
      this.onEnterFrame = this.doSeek;
   }
   function doReset()
   {
      this.t = 0;
      this.onEnterFrame = this.reset;
   }
   function reset()
   {
      this.t += 0.04;
      var _loc5_ = 1 - this.t;
      var _loc2_ = this.pts[0];
      _loc2_.t += DEL_THETA;
      _loc2_.a = this.a + Math.sin(_loc2_.t);
      _loc2_.wx = this.rlen * Math.cos(_loc2_.a);
      _loc2_.wy = this.rlen * Math.sin(_loc2_.a);
      _loc2_.x = this.t * _loc2_.wx + _loc5_ * _loc2_.x;
      _loc2_.y = this.t * _loc2_.wy + _loc5_ * _loc2_.y;
      var _loc4_;
      var _loc6_ = this.pts.length;
      var _loc3_ = 1;
      while(_loc3_ < _loc6_)
      {
         _loc4_ = _loc2_;
         _loc2_ = this.pts[_loc3_];
         _loc2_.t += DEL_THETA;
         _loc2_.a = this.a + MAX * Math.sin(_loc2_.t);
         _loc2_.wx = _loc4_.wx + this.rlen * Math.cos(_loc2_.a);
         _loc2_.wy = _loc4_.wy + this.rlen * Math.sin(_loc2_.a);
         _loc2_.x = this.t * _loc2_.wx + _loc5_ * _loc2_.x;
         _loc2_.y = this.t * _loc2_.wy + _loc5_ * _loc2_.y;
         _loc3_ = _loc3_ + 1;
      }
      this.doDraw();
      if(this.t >= 1)
      {
         this.onEnterFrame = this.update;
         Group.TendrilReset(this);
      }
   }
   function computeWave()
   {
      var _loc2_ = this.pts[0];
      _loc2_.t += DEL_THETA;
      _loc2_.a = this.a + Math.sin(_loc2_.t);
      _loc2_.wx = this.rlen * Math.cos(_loc2_.a);
      _loc2_.wy = this.rlen * Math.sin(_loc2_.a);
      var _loc4_;
      var _loc5_ = this.pts.length;
      var _loc3_ = 1;
      while(_loc3_ < _loc5_)
      {
         _loc4_ = _loc2_;
         _loc2_ = this.pts[_loc3_];
         _loc2_.t += DEL_THETA;
         _loc2_.a = this.a + MAX * Math.sin(_loc2_.t);
         _loc2_.wx = _loc4_.wx + this.rlen * Math.cos(_loc2_.a);
         _loc2_.wy = _loc4_.wy + this.rlen * Math.sin(_loc2_.a);
         _loc3_ = _loc3_ + 1;
      }
   }
   function doSeek()
   {
      this.t += 0.2;
      this.computeWave();
      var _loc4_ = Math.sin(this.t);
      var _loc5_ = 1 - _loc4_;
      var _loc2_;
      var _loc3_ = this.pts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.x = _loc4_ * _loc2_.gx + _loc5_ * _loc2_.wx;
         _loc2_.y = _loc4_ * _loc2_.gy + _loc5_ * _loc2_.wy;
         _loc3_ = _loc3_ - 1;
      }
      this.doDraw();
      if(this.t >= 1.5707963267948966)
      {
         delete this.onEnterFrame;
         this.doShake(20);
      }
   }
   function die(ai, af)
   {
      var _loc7_ = (af - ai) / this.pts.length;
      var _loc2_ = this.pts[0];
      _loc2_.a = ai;
      _loc2_.gx = this.rlen * Math.cos(ai);
      _loc2_.gy = this.rlen * Math.sin(ai);
      var _loc4_;
      var _loc6_ = this.pts.length;
      var _loc3_ = 1;
      while(_loc3_ < _loc6_)
      {
         _loc4_ = _loc2_;
         _loc2_ = this.pts[_loc3_];
         _loc2_.a = ai + _loc3_ * _loc7_;
         _loc2_.gx = _loc4_.gx + this.rlen * Math.cos(_loc2_.a);
         _loc2_.gy = _loc4_.gy + this.rlen * Math.sin(_loc2_.a);
         _loc3_ = _loc3_ + 1;
      }
      this.t = 0;
      this.onEnterFrame = this.doFall;
   }
   function doFall()
   {
      this.t += 0.07;
      var _loc4_ = Math.sin(this.t);
      var _loc5_ = 1 - _loc4_;
      var _loc2_;
      var _loc3_ = this.pts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.x = _loc4_ * _loc2_.gx + _loc5_ * _loc2_.x;
         _loc2_.y = _loc4_ * _loc2_.gy + _loc5_ * _loc2_.y;
         _loc3_ = _loc3_ - 1;
      }
      this.doDraw();
      if(this.t >= 1.5707963267948966)
      {
         delete this.onEnterFrame;
         Group.TendrilDead(this);
      }
   }
   function doWait(time)
   {
      this.t = time;
      this.onEnterFrame = this.wait;
   }
   function wait()
   {
      if(this.t-- <= 0)
      {
         delete this.onEnterFrame;
         Group.WaitDone(this);
      }
   }
   function doShake(time)
   {
      var _loc2_;
      var _loc3_ = 1;
      while(_loc3_ < this.pts.length)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.gx = _loc2_.x;
         _loc2_.gy = _loc2_.y;
         _loc3_ = _loc3_ + 1;
      }
      this.t = time;
      this.onEnterFrame = this.shake;
   }
   function shake()
   {
      var _loc2_;
      var _loc3_ = this.pts.length - 1;
      while(_loc3_ >= 1)
      {
         _loc2_ = this.pts[_loc3_];
         _loc2_.x = _loc2_.gx - 4 + 8 * Math.random();
         _loc2_.y = _loc2_.gy - 4 + 8 * Math.random();
         _loc3_ = _loc3_ - 1;
      }
      this.doDraw();
      if(--this.t <= 0)
      {
         delete this.onEnterFrame;
         Group.ShakeDone(this);
      }
   }
}
