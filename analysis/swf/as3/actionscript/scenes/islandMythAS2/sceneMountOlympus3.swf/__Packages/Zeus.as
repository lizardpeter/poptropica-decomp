class Zeus extends MovieClip
{
   var ga;
   var gx;
   var gy;
   var myChar;
   var onEnterFrame;
   var t;
   var vx;
   var vy;
   static var V_MAX = 12;
   var vulnerable = true;
   function Zeus()
   {
      super();
   }
   function init()
   {
      this.myChar.avatar.gotoAndPlay("soar");
      this.myChar.avatar.meanEyes();
      this.t = 0;
      this.vx = 0;
      this.vy = 0;
      this.doFloat();
   }
   function doFloat()
   {
      this.t = 0;
      this.gx = this._x;
      this.gy = this._y;
      this.onEnterFrame = this.float;
   }
   function chargeTo(x, y)
   {
      this.ga = 57.29577951308232 * Math.atan2(x - this._x,- (y - this._y));
      this.gx = x;
      this.gy = y;
      this.vx = x - this._x;
      this.vy = y - this._y;
      if(x > this._x)
      {
         this._xscale = -100;
      }
      else
      {
         this._xscale = 100;
      }
      this.t = 6;
      this.onEnterFrame = this.waitCharge;
   }
   function waitCharge()
   {
      if(--this.t <= 0)
      {
         this.onEnterFrame = this.charge;
      }
   }
   function charge()
   {
      var _loc3_ = this.t;
      this.t += 0.1;
      var _loc2_ = Math.sin(this.t) - Math.sin(_loc3_);
      this._rotation += (this.ga - this._rotation) / 4;
      this._x += _loc2_ * this.vx;
      this._y += _loc2_ * this.vy;
      if(this.t >= 1.5707963267948966)
      {
         this.vx = this.vy = 0;
         this.t = 0;
         this.onEnterFrame = this.endCharge;
      }
   }
   function endCharge()
   {
      this._rotation += (- this._rotation) / 4;
      if(Math.abs(this._rotation) < 2)
      {
         this._rotation = 0;
         delete this.onEnterFrame;
         this.vulnerable = true;
         this.myChar.unElectrify();
         this._parent.zeusDone();
      }
   }
   function flyRandom(minx, maxx, miny, maxy)
   {
      this.gx = minx + (maxx - minx) * Math.random();
      this.gy = miny + (maxy - miny) * Math.random();
      if(this.gx > this._x)
      {
         this._xscale = -100;
      }
      else
      {
         this._xscale = 100;
      }
      this.onEnterFrame = this.gmove;
   }
   function flyOut()
   {
      this.flyTo(this._x,-1000);
   }
   function doShock()
   {
      this.myChar.avatar.gotoAndPlay("hurt");
      var wait = 10;
      this.myChar.onEnterFrame = function()
      {
         if(--wait <= 0)
         {
            this.myChar.avatar.gotoAndPlay("soar");
            this.myChar.avatar.meanEyes();
            delete this.myChar.onEnterFrame;
         }
         else
         {
            this.myChar._parent._x += -4 + 8 * Math.random();
            this.myChar._parent._y += -4 + 8 * Math.random();
         }
      };
   }
   function float()
   {
      this.t += 0.08;
      this._y = this.gy + 16 * Math.sin(this.t);
   }
   function flyTo(x, y)
   {
      this.gx = x;
      this.gy = y;
      this.onEnterFrame = this.gseek;
   }
   function gmove()
   {
      var _loc4_ = (this.gx - this._x) / 0.5;
      var _loc3_ = (this.gy - this._y) / 0.5;
      if(Math.abs(_loc4_) < 0.5 && Math.abs(_loc3_) < 0.5)
      {
         this._x = this.gx;
         this._y = this.gy;
         delete this.onEnterFrame;
         this._parent.zeusDone();
         return undefined;
      }
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ > V_MAX)
      {
         _loc2_ = V_MAX / _loc2_;
         _loc4_ *= _loc2_;
         _loc3_ *= _loc2_;
      }
      this.vx += (_loc4_ - this.vx) / 2;
      this.vy += (_loc3_ - this.vy) / 2;
      this._x += this.vx;
      this._y += this.vy;
   }
   function gseek()
   {
      var _loc3_ = this.gx - this._x;
      var _loc2_ = this.gy - this._y;
      if(Math.abs(_loc3_) < 1 && Math.abs(_loc2_) < 1)
      {
         this._x = this.gx;
         this._y = this.gy;
         this.onEnterFrame = this.float;
         this._parent.zeusDone();
      }
      else
      {
         this._x += _loc3_ / 10;
         this._y += _loc2_ / 10;
      }
   }
}
