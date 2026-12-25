class Gust extends MovieClip
{
   var curID;
   var onEnterFrame;
   var stx;
   var t;
   var vx;
   var whirls;
   static var Duration = 6.283185307179586;
   static var SINE = 1;
   static var SPIRAL = 2;
   function Gust()
   {
      super();
      this.whirls = new Array();
   }
   function doStart(maxT)
   {
      this.t = maxT;
      this.curID = 0;
      this.vx = 20;
      this.stx = 0;
      this.makeWhirl();
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.stx += this.vx;
      if(this.t-- <= 0)
      {
         if(this.whirls.length == 0)
         {
            this._parent.gustDone();
            this.removeMovieClip();
            return undefined;
         }
      }
      else if(this.t % 6 == 0 && this.whirls.length < 8)
      {
         this.makeWhirl();
      }
      var _loc2_;
      var _loc3_ = this.whirls.length - 1;
      var _loc4_;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.whirls[_loc3_];
         _loc2_.alph -= 2;
         if(_loc2_.alph < 20)
         {
            false;
            this.doSplice(_loc3_);
         }
         if(_loc2_.mode == SINE)
         {
            if(_loc2_.t < _loc2_.maxT)
            {
               this.doSine(_loc2_);
            }
            else if(Math.random() < 0.5)
            {
               _loc2_.mode = SPIRAL;
               _loc4_ = Math.cos(_loc2_.t);
               _loc2_.t = Math.atan2(_loc4_,this.vx);
               if(_loc4_ < 0)
               {
                  _loc2_.dt = -0.3;
               }
               else
               {
                  _loc2_.dt = 0.3;
               }
            }
            else
            {
               _loc2_.maxT += Duration;
            }
         }
         else
         {
            this.doSpiral(_loc2_);
         }
         _loc3_ = _loc3_ - 1;
      }
      this.doDraw();
   }
   function doDraw()
   {
      this.clear();
      var _loc7_;
      var _loc5_;
      var _loc4_;
      var _loc2_;
      var _loc6_ = this.whirls.length - 1;
      var _loc3_;
      while(_loc6_ >= 0)
      {
         _loc7_ = this.whirls[_loc6_];
         _loc5_ = _loc7_.pts;
         _loc2_ = _loc5_[0];
         this.lineStyle(3,16777215,_loc7_.alph);
         this.moveTo(_loc2_.x,_loc2_.y);
         _loc3_ = 1;
         while(_loc3_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc3_];
            this.curveTo(_loc2_.x,_loc2_.y,(_loc4_.x + _loc2_.x) / 2,(_loc4_.y + _loc2_.y) / 2);
            _loc2_ = _loc4_;
            _loc3_ = _loc3_ + 1;
         }
         _loc6_ = _loc6_ - 1;
      }
   }
   function doSine(w)
   {
      var _loc2_ = w.pts;
      if(_loc2_.length >= 20)
      {
         _loc2_.shift();
      }
      var _loc4_ = _loc2_[_loc2_.length - 1];
      w.t += 0.5;
      _loc2_.push({x:_loc4_.x + this.vx,y:w.y + w.A * Math.sin(w.t)});
   }
   function doSpiral(w)
   {
      var _loc2_ = w.pts;
      if(_loc2_.length >= 60)
      {
         _loc2_.shift();
      }
      var _loc3_ = _loc2_[_loc2_.length - 1];
      w.t += w.dt;
      w.A *= 0.96;
      _loc2_.push({x:_loc3_.x + w.A * Math.cos(w.t),y:_loc3_.y + w.A * Math.sin(w.t)});
   }
   function makeWhirl()
   {
      var _loc2_ = new Object();
      _loc2_.A = 6 + 2 * Math.random();
      _loc2_.t = 6.283185307179586 * Math.random();
      _loc2_.maxT = (1.5 + 2 * Math.random()) * 3.141592653589793;
      _loc2_.alph = 100;
      _loc2_.mode = SINE;
      _loc2_.x = this.stx - 20 + 40 * Math.random();
      _loc2_.y = -50 + 100 * Math.random();
      var _loc3_ = {x:_loc2_.x + 4,y:_loc2_.y + _loc2_.A * Math.sin(_loc2_.t)};
      _loc2_.pts = [_loc3_];
      this.whirls.push(_loc2_);
   }
   function doSplice(i)
   {
      this.whirls[i] = this.whirls[this.whirls.length - 1];
      this.whirls.length -= 1;
   }
   function testHit(mc)
   {
      var _loc4_ = 0.017453292519943295 * this._rotation;
      var _loc6_ = Math.cos(_loc4_);
      var _loc5_ = Math.sin(_loc4_);
      var _loc3_ = mc._x - this._x;
      var _loc2_ = mc._y - this._y;
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ > this.stx * this.stx)
      {
         return false;
      }
      var _loc7_ = _loc3_ * _loc6_ + _loc2_ * _loc5_;
      _loc3_ -= _loc7_ * _loc6_;
      _loc2_ -= _loc7_ * _loc5_;
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ < 3600)
      {
         return true;
      }
      return false;
   }
}
