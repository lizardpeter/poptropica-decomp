class GrabHitObj extends NinjaHitObj
{
   var airControl;
   var cos;
   var gRotate;
   var hitClip;
   var hittable;
   var holdTime;
   var r;
   var resetTimer;
   var sin;
   var updateFunc;
   static var RELEASE_DIST = 200;
   static var MAX_HOLD_TIME = 70;
   static var SLIP_TIME = 40;
   static var RESET_TIME = 15;
   static var OFF_Y_PCT = -0.5;
   var slipSpeed = 0.2;
   function GrabHitObj(hit)
   {
      super(hit);
      this.resetTimer = 0;
   }
   function doHit(char, mouseIsDown)
   {
      var _loc6_ = char._x - this.hitClip._x;
      var _loc5_ = char._y - 50 - this.hitClip._y;
      var _loc7_ = _loc6_ * this.cos + _loc5_ * this.sin;
      if(Math.abs(_loc7_) > this.r)
      {
         return false;
      }
      var _loc3_ = _loc6_ * this.sin - _loc5_ * this.cos;
      if(_loc3_ > NinjaHitObj.HIT_DIST || Math.abs(_loc3_) > NinjaHitObj.CHECK_DIST)
      {
         return false;
      }
      char._x -= _loc3_ * this.sin;
      char._y += _loc3_ * this.cos;
      var _loc4_ = char.speed * this.sin - char.vSpeed * this.cos;
      if(char.currentHit != null || char._y >= NinjaHitObj.scene.baseGround - 4 || char.hurting == true || this.resetTimer > 0)
      {
         if(_loc4_ > 0)
         {
            return false;
         }
         if(char.falling == false && char.jumping == false)
         {
            char.speed = 0;
            char.accel = 0;
            if(this.sin > 0)
            {
               char.pushLeft = true;
            }
            else
            {
               char.pushRight = true;
            }
         }
         else
         {
            char.pushLeft = char.pushRight = false;
            char.speed += -2 * _loc4_ * this.sin;
            char.vSpeed += 2 * _loc4_ * this.cos;
         }
         return false;
      }
      this.airControl = mouseIsDown;
      this.playerGrab();
      return true;
   }
   function testHit(mc)
   {
      var _loc6_ = NinjaHitObj.char._x - this.hitClip._x;
      var _loc5_ = NinjaHitObj.char._y - 50 - this.hitClip._y;
      var _loc8_ = _loc6_ * this.cos + _loc5_ * this.sin;
      if(Math.abs(_loc8_) > this.r)
      {
         return false;
      }
      var _loc7_ = _loc6_ * this.sin - _loc5_ * this.cos;
      if(_loc7_ > NinjaHitObj.HIT_DIST || Math.abs(_loc7_) > NinjaHitObj.CHECK_DIST)
      {
         return false;
      }
      var _loc3_;
      for(var _loc4_ in NinjaHitObj.scene)
      {
         mc = NinjaHitObj.scene[_loc4_];
         if(mc.funcName == "platformHit" && NinjaHitObj.char.hit.hitTest(mc) == true)
         {
            _loc3_ = mc._y + (NinjaHitObj.char._x - mc._x) * Math.tan(mc._rotation * NinjaHitObj.RAD_PER_DEG);
            if(Math.abs(_loc3_ - NinjaHitObj.char._y) <= 10)
            {
               NinjaHitObj.char.ground = _loc3_;
               NinjaHitObj.char.currentHit = mc;
               return false;
            }
         }
      }
      return true;
   }
   function playerGrab()
   {
      if(this.hitClip._rotation < 0)
      {
         NinjaHitObj.char._xscale = - NinjaHitObj.char.charScale;
      }
      else
      {
         NinjaHitObj.char._xscale = NinjaHitObj.char.charScale;
      }
      NinjaHitObj.char.falling = NinjaHitObj.char.jumping = false;
      NinjaHitObj.char.charState = null;
      NinjaHitObj.char.avatar.gotoAndPlay("wallGrab");
      NinjaHitObj.char.speed = NinjaHitObj.char.vSpeed = 0;
      NinjaHitObj.curObj = this;
      this.gRotate = Math.abs(this.hitClip._rotation) - 90;
      this.holdTime = 0;
      this.hittable = false;
      this.setPressFunc(this.playerJump);
      this.saveCharLoop();
      this.updateFunc = this.playerHold;
      this.hitClip.onEnterFrame = this.hitClip.ninjaUpdate;
   }
   function playerHold()
   {
      if(this.testHit(NinjaHitObj.char) == false || NinjaHitObj.char._y > NinjaHitObj.scene.baseGround || NinjaHitObj.char.hurting == true)
      {
         this.releasePlayer(true);
         return undefined;
      }
      var _loc5_;
      var _loc4_;
      if(this.airControl == true)
      {
         _loc5_ = this.hitClip._parent._xmouse - this.hitClip._x;
         _loc4_ = this.hitClip._parent._ymouse - this.hitClip._y;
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
         NinjaHitObj.char.speed += _loc3_ * this.cos;
         NinjaHitObj.char.vSpeed += _loc3_ * this.sin;
         NinjaHitObj.char._x += NinjaHitObj.char.speed;
         NinjaHitObj.char._y += NinjaHitObj.char.vSpeed;
      }
      var _loc2_ = this.gRotate - NinjaHitObj.char.avatar._rotation;
      if(_loc2_ > 180)
      {
         _loc2_ -= 360;
      }
      else if(_loc2_ < -180)
      {
         _loc2_ += 360;
      }
      NinjaHitObj.char.avatar._rotation += _loc2_ / 4;
   }
   function playerJump()
   {
      var _loc2_ = this.hitClip._parent._xmouse - NinjaHitObj.char._x;
      var _loc4_ = this.hitClip._parent._ymouse - NinjaHitObj.char._y;
      var _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc4_ * _loc4_);
      if(_loc3_ == 0)
      {
         _loc3_ = 1;
      }
      _loc2_ /= _loc3_;
      _loc4_ /= _loc3_;
      if(_loc2_ > 0)
      {
         NinjaHitObj.char._xscale = - NinjaHitObj.char.charScale;
      }
      else
      {
         NinjaHitObj.char._xscale = NinjaHitObj.char.charScale;
      }
      NinjaHitObj.char.speed = NinjaHitObj.char.highJump * _loc2_;
      NinjaHitObj.char.vSpeed = (- NinjaHitObj.char.highJump) * _loc4_;
      NinjaHitObj.char.jumping = true;
      NinjaHitObj.char.charState = "jump";
      NinjaHitObj.char.avatar.gotoAndPlay("wallJump");
      NinjaHitObj.bgPress.apply(NinjaHitObj.scene.bg);
      this.releasePlayer(false);
   }
   function playerSlip()
   {
      NinjaHitObj.char.falling = true;
      NinjaHitObj.char.jumping = false;
      NinjaHitObj.char.spin = 0;
      NinjaHitObj.char.targetX = NinjaHitObj.char._x;
      NinjaHitObj.char.targetY = NinjaHitObj.char._y;
      this.releasePlayer(false);
   }
   function waitReset()
   {
      if(--this.resetTimer > 0 && (NinjaHitObj.char.falling == true || NinjaHitObj.char.jumping == true))
      {
         return undefined;
      }
      this.resetTimer = 0;
      delete this.hitClip.onEnterFrame;
   }
   function releasePlayer(canHit)
   {
      NinjaHitObj.curObj = null;
      this.hittable = true;
      this.resumeCharLoop();
      if(canHit == false)
      {
         this.resetTimer = RESET_TIME;
         this.updateFunc = this.waitReset;
      }
      else
      {
         delete this.hitClip.onEnterFrame;
      }
   }
}
