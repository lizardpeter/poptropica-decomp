class Day2Zeus extends MovieClip
{
   var curState;
   var ga;
   var gx;
   var gy;
   var hit;
   var myChar;
   var onEnterFrame;
   var player;
   var timer;
   var vx;
   var vy;
   var waitTime;
   static var WAIT = 1;
   static var CHARGE = 2;
   var id = "hit";
   var funcName = "enemyHit";
   var comicSound = "pow";
   var hitSpin = -12;
   var hitVSpeed = 0;
   var hitSpeed = 15;
   function Day2Zeus()
   {
      super();
      this.ga = this.vx = this.vy = 0;
      this.timer = 0;
      this.hit._visible = false;
   }
   function doStart()
   {
      this.waitTime = 400;
      this.curState = WAIT;
      this.player = this._parent.char;
      this.myChar.avatar.gotoAndPlay("soar");
      this.myChar.avatar.meanEyes();
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this._x += this.vx;
      this._y += this.vy;
      this._rotation += (this.ga - this._rotation) / 8;
      if(this.curState == WAIT)
      {
         this.doWait();
      }
      else if(this.curState == CHARGE)
      {
         this.myChar._y += (- this.myChar._y) / 4;
         this.doCharge();
      }
   }
   function doWait()
   {
      if(this.waitTime-- <= 0)
      {
         this.pickTarget();
         this.curState = CHARGE;
      }
      if(this.player._x > this._x)
      {
         this.myChar._xscale = - this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      this.timer += 0.08;
      this.myChar._y = 16 * Math.sin(this.timer);
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function wait(t)
   {
      if(t == null)
      {
         this.waitTime = 120;
      }
      else
      {
         this.waitTime = t;
      }
      this.curState = WAIT;
   }
   function pickTarget()
   {
      var _loc4_ = this.player._x - this._x;
      var _loc2_ = this.player._y - this._y;
      var _loc3_ = Math.sqrt(_loc4_ * _loc4_ + _loc2_ * _loc2_);
      if(_loc3_ < 300)
      {
         this.gx = this._x - 1000 * _loc4_ / _loc3_;
         _loc2_ = this._y - 1000 * _loc2_ / _loc3_;
      }
      else
      {
         this.gx = this._x + _loc4_ + 600 * _loc4_ / _loc3_;
         this.gy = this._y + _loc2_ + 600 * _loc2_ / _loc3_;
      }
      if(this.gx > this._x)
      {
         this.myChar._xscale = - this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
      this.ga = 57.29577951308232 * Math.atan2(this.gx - this._x,- (this.gy - this._y));
   }
   function doCharge()
   {
      var _loc4_ = this.gx - this._x;
      var _loc3_ = this.gy - this._y;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc2_ < 20)
      {
         this.vx = this.vy = this.ga = 0;
         this.wait();
         return undefined;
      }
      if(_loc2_ < 60)
      {
         this.vx += _loc4_ / 10 - this.vx;
         this.vy += _loc3_ / 10 - this.vy;
      }
      else
      {
         this.vx += 2 * _loc4_ / _loc2_;
         this.vy += 2 * _loc3_ / _loc2_;
      }
   }
}
