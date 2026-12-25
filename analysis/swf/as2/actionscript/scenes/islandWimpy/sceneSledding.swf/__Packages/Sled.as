class Sled extends MovieClip
{
   var char;
   var cos;
   var curTrack;
   var ducking;
   var force;
   var radius;
   var sin;
   var snowDepth;
   var snowParts;
   var snowSpray;
   var vx;
   var vy;
   static var JUMP_Y = -100;
   static var DUCK_Y = -50;
   static var JUMP_POWER = -34;
   var RAD_PER_DEG = 0.017453292519943295;
   var DEG_PER_RAD = 57.29577951308232;
   function Sled()
   {
      super();
      this.force = {fx:0,fy:0,ftheta:0};
      this.vx = this.vy = 0;
      this.ducking = false;
      this.curTrack = null;
      this.radius = this._width / 2;
      this.cos = 1;
      this.sin = 0;
   }
   function init()
   {
      this.initSnow();
   }
   function initSnow()
   {
      this.snowSpray = SledGame.CurGame.makeHighClip();
      this.snowSpray.filters = [new flash.filters.GlowFilter(0,1,2,2,2)];
      this.snowSpray._x = this._x + this.radius;
      this.snowParts = [];
      this.snowDepth = 0;
   }
   function doRotate(deg)
   {
      this._rotation += deg;
      var _loc2_ = this.RAD_PER_DEG * this._rotation;
      this.cos = Math.cos(_loc2_);
      this.sin = Math.sin(_loc2_);
   }
   function doDuck()
   {
      this.ducking = true;
      this.char.avatar.gotoAndPlay("duck");
   }
   function endDuck()
   {
      if(this.char.avatar.charState == "duck")
      {
         this.char.avatar.play();
      }
      else
      {
         this.ducking = false;
         this.char.avatar.gotoAndStop("stand");
      }
   }
   function doUpdate(isMouseDown)
   {
      if(isMouseDown == true)
      {
         if(this._ymouse < JUMP_Y)
         {
            if(this.ducking == true)
            {
               this.endDuck();
            }
            if(this.curTrack != null)
            {
               this.force.fx += 4;
               this.force.fy += JUMP_POWER;
               this.char.avatar.gotoAndPlay("score");
            }
         }
         else if(this.ducking == false && this._ymouse > DUCK_Y)
         {
            this.doDuck();
         }
      }
      else if(this.ducking == true)
      {
         this.endDuck();
      }
      if(this.snowParts.length > 0)
      {
         this.snowSpray._x = this._x + this.cos * this.radius;
         this.snowSpray._y = this._y + this.sin * this.radius;
         this.doSnow();
      }
      if(this.curTrack != null)
      {
         this.makeSnow();
      }
   }
   function doSnow()
   {
      var _loc2_;
      var _loc4_ = this.snowParts.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = this.snowParts[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_.vy += 2;
         _loc2_._xscale = _loc2_._yscale *= 0.9;
         _loc3_ = _loc3_ + 1;
      }
      if(_loc2_._xscale < 20)
      {
         _loc2_.removeMovieClip();
         this.snowParts.length = _loc4_ - 1;
      }
   }
   function makeSnow()
   {
      var _loc2_ = this.snowSpray.attachMovie("Snow","s" + this.snowDepth,this.snowDepth++);
      _loc2_._x = 0.5 * this.radius * (-1 + Math.random());
      _loc2_._y = 4 * Math.random();
      _loc2_.vy = -6 - 4 * Math.random();
      _loc2_.vx = (- this.vx) / 2;
      _loc2_._xscale = 80 + 20 * Math.random();
      _loc2_._yscale = 80 + 20 * Math.random();
      this.snowParts.unshift(_loc2_);
   }
   function applyForces()
   {
      this._rotation += this.force.ftheta;
      var _loc2_ = this.RAD_PER_DEG * this._rotation;
      this.cos = Math.cos(_loc2_);
      this.sin = Math.sin(_loc2_);
      this.vx = 0.98 * (this.vx + this.force.fx);
      this.vy = 0.98 * (this.vy + this.force.fy);
      this.force.fx = 0;
      this.force.fy = 1.5;
      this.force.ftheta = 0;
   }
   function throwChar()
   {
      var cvx = this.vx / 2;
      var cvy = this.vy - 12;
      this.char.onEnterFrame = function()
      {
         this._rotation += 3;
         this._x += cvx - this._parent.vx;
         this._y += cvy - this._parent.vy;
         if(this._y > 10)
         {
            cvy *= -0.9;
         }
         cvy += 1.5;
      };
   }
}
