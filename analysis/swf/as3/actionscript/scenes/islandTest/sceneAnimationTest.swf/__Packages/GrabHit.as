class GrabHit extends NinjaHit
{
   var _parent;
   var _rotation;
   var _x;
   var _y;
   var airControl;
   var cos;
   var gRotate;
   var hittable;
   var holdTime;
   var onEnterFrame;
   var onMouseDown;
   var onMouseUp;
   var r;
   var sin;
   static var RELEASE_DIST = 200;
   static var MAX_HOLD_TIME = 70;
   static var SLIP_TIME = 40;
   static var RESET_TIME = 40;
   var slipSpeed = 0.2;
   function GrabHit()
   {
      super();
   }
   function doHit(char, mouseIsDown)
   {
      if(char.currentHit != null || char._y >= NinjaHit.scene.baseGround || char.hurting == true)
      {
         return false;
      }
      var _loc5_ = char._x - this._x;
      var _loc4_ = char._y - 50 - this._y;
      var _loc6_ = _loc5_ * this.cos + _loc4_ * this.sin;
      if(Math.abs(_loc6_) > this.r)
      {
         return false;
      }
      var _loc3_ = _loc5_ * this.sin - _loc4_ * this.cos;
      if(_loc3_ > NinjaHit.SNAP_DIST || Math.abs(_loc3_) > NinjaHit.HIT_DIST)
      {
         return false;
      }
      if(char.speed * this.sin - char.vSpeed * this.cos > 0)
      {
         return false;
      }
      char._x -= _loc3_ * this.sin;
      char._y -= _loc3_ * (- this.cos);
      this.airControl = mouseIsDown;
      this.playerGrab();
      return true;
   }
   function testHit(mc)
   {
      var _loc4_ = NinjaHit.char._x - this._x;
      var _loc3_ = NinjaHit.char._y - 50 - this._y;
      var _loc5_ = _loc4_ * this.cos + _loc3_ * this.sin;
      if(Math.abs(_loc5_) > this.r)
      {
         return false;
      }
      var _loc2_ = _loc4_ * this.sin - _loc3_ * this.cos;
      if(_loc2_ > NinjaHit.SNAP_DIST || Math.abs(_loc2_) > NinjaHit.HIT_DIST)
      {
         return false;
      }
      if(_loc2_ > 0)
      {
         return true;
      }
   }
   function playerGrab()
   {
      if(this._rotation < 0)
      {
         NinjaHit.char._xscale = - NinjaHit.char.charScale;
      }
      else
      {
         NinjaHit.char._xscale = NinjaHit.char.charScale;
      }
      NinjaHit.char.falling = NinjaHit.char.jumping = false;
      NinjaHit.char.charState = null;
      NinjaHit.char.avatar.gotoAndPlay("wallGrab");
      NinjaHit.char.speed = NinjaHit.char.vSpeed = 0;
      this.gRotate = Math.abs(this._rotation) - 90;
      this.holdTime = 0;
      this.hittable = false;
      this.onMouseDown = this.playerJump;
      this.saveCharLoop();
      this.onEnterFrame = this.playerHold;
   }
   function playerHold()
   {
      if(this.testHit(NinjaHit.char) == false || NinjaHit.char._y > NinjaHit.scene.baseGround || NinjaHit.char.hurting == true)
      {
         this.playerRelease(true);
         return undefined;
      }
      var _loc5_;
      var _loc4_;
      if(this.airControl == true)
      {
         _loc5_ = this._parent._xmouse - this._x;
         _loc4_ = this._parent._ymouse - this._y;
         if(_loc5_ * this.sin - _loc4_ * this.cos >= RELEASE_DIST)
         {
            this.playerJump();
            return undefined;
         }
      }
      if(++this.holdTime > MAX_HOLD_TIME)
      {
         this.playerSlip();
         return undefined;
      }
      var _loc3_;
      if(this.holdTime > SLIP_TIME)
      {
         _loc3_ = this.slipSpeed * this.sin;
         NinjaHit.char.speed += _loc3_ * this.cos;
         NinjaHit.char.vSpeed += _loc3_ * this.sin;
         NinjaHit.char._x += NinjaHit.char.speed;
         NinjaHit.char._y += NinjaHit.char.vSpeed;
      }
      var _loc2_ = this.gRotate - NinjaHit.char.avatar._rotation;
      if(_loc2_ > 180)
      {
         _loc2_ -= 360;
      }
      else if(_loc2_ < -180)
      {
         _loc2_ += 360;
      }
      NinjaHit.char.avatar._rotation += _loc2_ / 4;
   }
   function playerJump()
   {
      var _loc2_ = this._parent._xmouse - NinjaHit.char._x;
      var _loc4_ = this._parent._ymouse - NinjaHit.char._y;
      var _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc4_ * _loc4_);
      if(_loc3_ == 0)
      {
         _loc3_ = 1;
      }
      _loc2_ /= _loc3_;
      _loc4_ /= _loc3_;
      if(_loc2_ > 0)
      {
         NinjaHit.char._xscale = - NinjaHit.char.charScale;
      }
      else
      {
         NinjaHit.char._xscale = NinjaHit.char.charScale;
      }
      NinjaHit.char.speed = NinjaHit.char.highJump * _loc2_;
      NinjaHit.char.vSpeed = (- NinjaHit.char.highJump) * _loc4_;
      NinjaHit.char.jumping = true;
      NinjaHit.char.charState = "jump";
      NinjaHit.char.avatar.gotoAndPlay("wallJump");
      this.playerRelease(false);
   }
   function playerSlip()
   {
      NinjaHit.char.falling = true;
      NinjaHit.char.jumping = false;
      NinjaHit.char.spin = 0;
      NinjaHit.char.targetX = NinjaHit.char._x;
      NinjaHit.char.targetY = NinjaHit.char._y;
      this.playerRelease(false);
   }
   function waitReset()
   {
      if(++this.holdTime < RESET_TIME && (NinjaHit.char.falling == true || NinjaHit.char.jumping == true))
      {
         return undefined;
      }
      this.holdTime = 0;
      this.hittable = true;
      delete this.onEnterFrame;
   }
   function playerRelease(canHit)
   {
      this.resumeCharLoop();
      this.hittable = canHit;
      if(canHit == false)
      {
         this.holdTime = 0;
         this.onEnterFrame = this.waitReset;
      }
      else
      {
         delete this.onEnterFrame;
      }
      this.onMouseUp = this.onMouseDown = null;
   }
}
