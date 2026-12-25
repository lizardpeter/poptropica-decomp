class Lander extends MovieClip
{
   var active;
   var cos;
   var fire;
   var onEnterFrame;
   var outline;
   var sin;
   var thrust;
   var thrusting;
   var vx;
   var vy;
   var rad_per_deg = 0.017453292519943295;
   var deg_per_rad = 57.29577951308232;
   var vmax = 30;
   var gravity = 0.2;
   var max_thrust = 1.2;
   function Lander()
   {
      super();
      this.active = false;
      this.fire._visible = false;
      this.vx = this.vy = 0;
      this.cos = 1;
      this.sin = 0;
      this.thrust = 0;
   }
   function doPause()
   {
      this.active = false;
      this.thrust = 0;
      this.onEnterFrame = this.fadeThrust;
   }
   function doResume()
   {
      this.onEnterFrame = this.doUpdate;
      this.active = true;
   }
   function onMouseDown()
   {
      if(this.active == false)
      {
         return undefined;
      }
      if(this.fire._visible == false)
      {
         this.fire._visible = true;
      }
      this.thrusting = true;
   }
   function onMouseUp()
   {
      this.thrusting = false;
   }
   function doUpdate()
   {
      var _loc4_ = this._parent._xmouse - this._x;
      var _loc3_ = this._parent._ymouse - this._y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      var _loc5_ = this.sin * _loc3_ + this.cos * _loc4_;
      this._rotation += this.deg_per_rad * (_loc5_ / (8 * _loc2_));
      this.cos = Math.cos(this.rad_per_deg * this._rotation);
      this.sin = Math.sin(this.rad_per_deg * this._rotation);
      if(this.thrusting == true)
      {
         this.thrust += 0.02;
         if(this.thrust > this.max_thrust)
         {
            this.thrust = this.max_thrust;
         }
         this.fire._xscale = this.fire._yscale = 20 + 80 * (this.thrust / this.max_thrust) + 4 * Math.random();
         this.vx += this.sin * this.thrust;
         this.vy -= this.cos * this.thrust;
      }
      else
      {
         this.thrust = 0;
         this.fadeThrust();
      }
      this.vy += this.gravity;
      _loc2_ = Math.sqrt(this.vx * this.vx + this.vy * this.vy);
      if(_loc2_ > this.vmax)
      {
         this.vx *= this.vmax / _loc2_;
         this.vy *= this.vmax / _loc2_;
         _loc2_ = this.vmax;
      }
      this._parent.speedMeter.update(_loc2_ / this.vmax);
   }
   function fadeThrust()
   {
      this.fire._xscale = this.fire._yscale *= 0.8;
      if(this.fire._xscale <= 1)
      {
         this.fire._xscale = this.fire._yscale = 0;
         this.fire._visible = false;
         if(this.active == false)
         {
            delete this.onEnterFrame;
         }
      }
   }
   function doExplode()
   {
      var _loc2_;
      for(var _loc5_ in this)
      {
         _loc2_ = this[_loc5_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_ == this.fire || _loc2_ == this.outline))
         {
            _loc2_.moving = true;
            _loc2_.vx = -4 + 8 * Math.random();
            _loc2_.vy = -4 - 6 * Math.random();
            _loc2_.omega = -2 + 4 * Math.random();
         }
      }
      var _loc4_ = [new flash.filters.BlurFilter(4,4,2)];
      var _loc3_ = 1;
      while(_loc3_ <= 12)
      {
         _loc2_ = this.attachMovie("MoonDust","d" + _loc3_,_loc3_);
         _loc2_._y = 30 - 10 * Math.random();
         _loc2_._x = -0.6 * this._width + 1.2 * this._width * Math.random();
         _loc2_.vx = -4 + 8 * Math.random();
         _loc2_.vy = -12 * Math.random();
         _loc2_.moving = true;
         _loc2_.dust = true;
         _loc2_.filters = _loc4_;
         _loc2_._xscale = _loc2_._yscale = 140 + 40 * Math.random();
         _loc2_._alpha = 60;
         _loc3_ = _loc3_ + 1;
      }
      this.outline._visible = false;
      this.onEnterFrame = this.explode;
   }
   function explode()
   {
      var _loc5_ = 0;
      var _loc4_ = Math.cos(this.rad_per_deg * this._rotation);
      var _loc3_ = Math.sin(this.rad_per_deg * this._rotation);
      var _loc2_;
      for(var _loc6_ in this)
      {
         _loc2_ = this[_loc6_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_.moving != true))
         {
            _loc5_ = _loc5_ + 1;
            _loc2_._x += _loc2_.vx * _loc4_ + _loc2_.vy * _loc3_;
            _loc2_._y += _loc2_.vy * _loc4_ - _loc2_.vx * _loc3_;
            if(_loc2_.dust == true)
            {
               _loc2_._xscale = _loc2_._yscale += 2;
               _loc2_._alpha -= 2;
               _loc2_.vx = 0.98 * _loc2_.vx;
               _loc2_.vy = 0.98 * (_loc2_.vy + this.gravity);
               if(_loc2_._alpha <= 4)
               {
                  _loc2_.removeMovieClip();
               }
            }
            else
            {
               if(_loc2_._y * _loc4_ + _loc2_._x * _loc3_ > 12)
               {
                  _loc2_.moving = false;
                  continue;
               }
               _loc2_.vy = 0.96 * (_loc2_.vy + 1);
               _loc2_.vx = 0.96 * _loc2_.vx;
               _loc2_._rotation += _loc2_.omega;
               _loc2_.omega *= 0.98;
            }
         }
      }
      if(_loc5_ == 0)
      {
         delete this.onEnterFrame;
         this._parent.explodeDone();
      }
   }
}
