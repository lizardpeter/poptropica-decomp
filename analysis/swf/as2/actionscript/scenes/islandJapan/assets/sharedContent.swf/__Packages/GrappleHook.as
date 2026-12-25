class GrappleHook extends MovieClip
{
   var anchor;
   var char;
   var curAngle;
   var curHit;
   var omega;
   var onEnterFrame;
   var radius;
   var ropeDraw;
   var vaulting;
   var vx;
   var vy;
   static var DEG_PER_RAD = 57.29577951308232;
   var NUM_PTS = 20;
   var ROPE_COLOR = 4668724;
   var ROPE_THICKNESS = 3;
   var MIN_RADIUS = 30;
   var MAX_RADIUS = 400;
   var MIN_SWING = 0;
   var MAX_SWING = 0.3141592653589793;
   var THROW_TIME = 15;
   var gravity = 2;
   var damp = 1;
   var offy = -35;
   function GrappleHook()
   {
      super();
      this.ropeDraw = this.createEmptyMovieClip("ropeDraw",1);
   }
   function doThrow(theChar, grappleHit)
   {
      this.char = theChar;
      this.curHit = grappleHit;
      this.char.action("blockNinja");
      this._x = this.char._x;
      this._y = this.char._y + this.offy;
      var _loc2_ = this.curHit._x - this._x;
      var _loc3_ = this.curHit._y - this._y;
      if(_loc2_ > 0)
      {
         this.char._xscale = - this.char.charScale;
      }
      else
      {
         this.char._xscale = this.char.charScale;
      }
      this.curAngle = Math.atan2(- _loc3_,- _loc2_);
      this.anchor._rotation = this.curAngle * DEG_PER_RAD;
      this.vx = _loc2_ / this.THROW_TIME;
      this.vy = _loc3_ / this.THROW_TIME - 0.5 * this.THROW_TIME;
      this.radius = Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_);
      this.radius *= 0.75;
      this._visible = true;
      this.onEnterFrame = this.doMove;
   }
   function doMove()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 1;
      var _loc3_ = this.curHit._x - this._x;
      var _loc2_ = this.curHit._y - this._y;
      this.anchor._rotation = DEG_PER_RAD * Math.atan2(this.vy,this.vx);
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ <= this.vx * this.vx + this.vy * this.vy)
      {
         this.doHook();
      }
      this.drawLine();
   }
   function doRetract()
   {
      var _loc4_ = this.char._x - this._x;
      var _loc3_ = this.char._y + this.offy - this._y;
      this._x += _loc4_ / 2 + this.char.speed;
      this._y += _loc3_ / 2 + this.char.vSpeed;
      var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      var _loc2_ = (- DEG_PER_RAD) * Math.atan(_loc3_,_loc4_) - this.anchor._rotation;
      if(_loc2_ > 180)
      {
         _loc2_ -= 360;
      }
      else if(_loc2_ < -180)
      {
         _loc2_ += 360;
      }
      this.anchor._rotation += _loc2_ / 4;
      if(_loc5_ < 40)
      {
         this.stopHook();
      }
      else
      {
         this.drawLine();
      }
   }
   function doHook()
   {
      this.vx = this.vy = 0;
      if(this.curAngle < -1.5707963267948966)
      {
         this.curAngle = 3.141592653589793;
      }
      else if(this.curAngle < 0)
      {
         this.curAngle = 0;
      }
      if(this.curAngle < 1.5707963267948966)
      {
         this.omega = this.curAngle / 8;
      }
      else
      {
         this.omega = (this.curAngle - 3.141592653589793) / 8;
      }
      this.char.currentHit = this.curHit;
      if(this.char._x < this._x)
      {
         this.char._xscale = - this.char.charScale;
         this.char.dir = -1;
      }
      else
      {
         this.char._xscale = this.char.charScale;
         this.char.dir = 1;
      }
      this.curHit.startHook();
      this.vaulting = true;
      this.char.avatar.gotoAndPlay("vaultNinja");
      this.onEnterFrame = this.doSwing;
   }
   function doSwing()
   {
      var _loc2_ = Math.cos(this.curAngle);
      var _loc3_ = Math.sin(this.curAngle);
      this.char._x += (this._x + this.radius * _loc2_ - this.char._x) / 8;
      this.char._y += (this._y + this.radius * _loc3_ - (this.char._y + this.offy)) / 8;
      this.char.avatar._rotation = this.char.dir * (DEG_PER_RAD * this.curAngle - 90);
      var _loc4_ = this.omega;
      this.omega = this.damp * (this.omega + this.gravity * _loc2_ / this.radius);
      if(this.vaulting && this.omega * this.char._xscale < 0)
      {
         this.vaulting = false;
         this.char.avatar.gotoAndPlay("climb");
      }
      this.curAngle += this.omega;
      this.drawLine();
   }
   function retractHook()
   {
      this.char.currentHit = null;
      this.char.ground = this.char.baseGround;
      this.char.speed = (this.char._parent._xmouse - this.char._x) / 10;
      this.char.vSpeed = (this.char._parent._ymouse - this.char._y) / 10;
      this.onEnterFrame = this.doRetract;
   }
   function stopHook()
   {
      delete this.onEnterFrame;
      this.ropeDraw.clear();
      this._visible = false;
      this.curHit = null;
   }
   function drawLine()
   {
      this.ropeDraw.clear();
      this.ropeDraw.lineStyle(this.ROPE_THICKNESS,this.ROPE_COLOR);
      this.ropeDraw.moveTo(0,0);
      this.ropeDraw.lineTo(this.char._x - this._x,this.char._y + this.offy - this._y);
   }
}
