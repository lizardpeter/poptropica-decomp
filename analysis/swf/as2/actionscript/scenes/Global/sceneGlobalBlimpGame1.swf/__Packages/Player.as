class Player extends Actor
{
   var ACCELERATION;
   var BASE_ACCELERATION;
   var FIRE_ASSET;
   var FRICTION;
   var GRAVITY;
   var MAX_DAMAGE;
   var MAX_VELOCITY;
   var mClip;
   var mCrashing;
   var mFireContainer;
   var mFiring;
   var mLifeLevel;
   var mScale;
   var mTotalDamage;
   var mVelocity;
   var mWaterLevelClip;
   var mRopeVelocity = 0;
   var mLeakCounter = 0;
   var mLeakWait = 0;
   var mMode = "bucket";
   var mHoldingRock = false;
   var ROPE_ACCELERATION = 2;
   var ROCK_ACCELERATION = 0.2;
   function Player(scope, position, asset)
   {
      super(scope,position,asset);
      trace("Player :: new Player :: " + arguments);
   }
   function toString()
   {
      return "Player";
   }
   function fly()
   {
      super.fly();
      this.moveTow();
   }
   function update(cameraOffset)
   {
      super.update(cameraOffset);
      if(this.mMode == "bucket")
      {
         this.bucketLeak(cameraOffset);
         this.updateFire();
         if(this.mFiring)
         {
            this.createFire(cameraOffset);
         }
      }
   }
   function fire()
   {
      if(!this.mCrashing)
      {
         if(this.mMode == "bucket")
         {
            this.swingDoor(true);
            _global.setTimeout(Delegate.create(this,this.startFire,true),150);
         }
         else if(this.mMode == "claw")
         {
            this.openClaw(true);
         }
         return true;
      }
      return false;
   }
   function ceaseFire()
   {
      if(this.mMode == "bucket")
      {
         this.swingDoor(false);
         _global.setTimeout(Delegate.create(this,this.startFire,false),200);
      }
      else if(this.mMode == "claw")
      {
         this.openClaw(false);
      }
   }
   function setWaterLevelUIClip(clip)
   {
      this.mWaterLevelClip = clip;
   }
   function setLifeLevelUIClip(clip)
   {
      this.mLifeLevel = clip;
   }
   function set mode(newMode)
   {
      this.mMode = newMode;
   }
   function get mode()
   {
      return this.mMode;
   }
   function getHitClip()
   {
      return this.mClip.hit;
   }
   function takeDamage(damage)
   {
      if(super.takeDamage(damage))
      {
         if(this.mTotalDamage < this.MAX_DAMAGE)
         {
            this.mLifeLevel._xscale = this.mTotalDamage / this.MAX_DAMAGE * 100;
         }
         else
         {
            this.mLifeLevel._xscale = 100;
         }
         return true;
      }
      return false;
   }
   function getClawPosition(cameraOffset)
   {
      var _loc2_ = new flash.geom.Point(this.mClip.line.clawTarget._x,this.mClip.line.clawTarget._y);
      this.mClip.line.localToGlobal(_loc2_);
      _loc2_.x += cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX;
      _loc2_.y += cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY;
      return _loc2_;
   }
   function setDirection(direction)
   {
      super.setDirection(direction);
      var _loc3_ = this.mClip.balloon.logo;
      if(!caurina.transitions.Tweener.isTweening(_loc3_))
      {
         if(direction > 0 && _loc3_._xscale != this.mScale)
         {
            caurina.transitions.Tweener.addTween(_loc3_,{time:0.25,transition:"easeInSine",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(_loc3_,{delay:0.25,time:0,transition:"linear",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(_loc3_,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:this.mScale});
         }
         else if(direction < 0 && _loc3_._xscale != - this.mScale)
         {
            caurina.transitions.Tweener.addTween(_loc3_,{time:0.25,transition:"easeInSine",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(_loc3_,{delay:0.25,time:0,transition:"linear",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(_loc3_,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:- this.mScale});
         }
      }
   }
   function startFire(start)
   {
      if(start == undefined)
      {
         start = true;
      }
      this.mFiring = start;
   }
   function assetLoaded()
   {
      super.assetLoaded();
      this.mClip.line.gotoAndStop(this.mMode);
   }
   function swingDoor(open)
   {
      caurina.transitions.Tweener.removeTweens(this.mClip.line.leftDoor);
      caurina.transitions.Tweener.removeTweens(this.mClip.line.rightDoor);
      var _loc3_ = -90;
      var _loc2_ = 90;
      var _loc6_ = "linear";
      var _loc5_ = 0.2;
      if(open)
      {
         _loc3_ = 0;
         _loc2_ = 0;
         _loc6_ = "easeOutElastic";
         _loc5_ = 0.75;
      }
      caurina.transitions.Tweener.addTween(this.mClip.line.leftDoor,{_rotation:_loc3_,time:_loc5_,transition:_loc6_});
      caurina.transitions.Tweener.addTween(this.mClip.line.rightDoor,{_rotation:_loc2_,time:_loc5_,transition:_loc6_});
   }
   function openClaw(open, target)
   {
      caurina.transitions.Tweener.removeTweens(this.mClip.line.leftClaw);
      caurina.transitions.Tweener.removeTweens(this.mClip.line.rightClaw);
      var _loc3_ = -20;
      var _loc2_ = 20;
      var _loc6_ = "linear";
      var _loc5_ = 0.2;
      if(open)
      {
         _loc3_ = 15;
         _loc2_ = -15;
         _loc6_ = "easeOutElastic";
         _loc5_ = 0.75;
      }
      else if(target)
      {
         _loc3_ = -10;
         _loc2_ = 10;
      }
      caurina.transitions.Tweener.addTween(this.mClip.line.leftClaw,{_rotation:_loc3_,time:_loc5_,transition:_loc6_});
      caurina.transitions.Tweener.addTween(this.mClip.line.rightClaw,{_rotation:_loc2_,time:_loc5_,transition:_loc6_});
   }
   function updateFire()
   {
      for(var _loc2_ in this.mFireContainer)
      {
         this.updateFireClip(this.mFireContainer[_loc2_]);
      }
   }
   function createFire(cameraOffset, leak)
   {
      var _loc4_ = 5;
      var _loc2_ = new flash.geom.Point(this.mClip.line.bucket._x,this.mClip.line.bucket._y);
      this.mClip.line.localToGlobal(_loc2_);
      _loc2_.x += cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX;
      _loc2_.y += cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY;
      var _loc11_ = _loc2_.x + utils.Utils.getRandomNumber(- _loc4_,_loc4_);
      var _loc10_ = _loc2_.y + utils.Utils.getRandomNumber(0,_loc4_);
      var _loc5_ = utils.Utils.getRandomNumber(100,220);
      var _loc6_ = this.mFireContainer.getNextHighestDepth();
      var _loc3_ = this.mFireContainer.attachMovie(this.FIRE_ASSET,this.FIRE_ASSET + _loc6_,_loc6_,{_x:_loc11_,_y:_loc10_,_xscale:_loc5_,_yscale:_loc5_});
      var _loc7_ = utils.Utils.getRandomNumber(1,5);
      var _loc9_;
      var _loc8_;
      if(leak)
      {
         _loc3_.velX = 0;
         _loc3_.velY = 0;
      }
      else
      {
         _loc9_ = Math.sin((this.mClip.line._rotation + 180) * 3.141592653589793 / 180) * _loc7_;
         _loc8_ = Math.cos((this.mClip.line._rotation + 180) * 3.141592653589793 / 180) * _loc7_ * -1;
         _loc3_.velX = _loc9_ + utils.Utils.getRandomNumber(-3,3);
         _loc3_.velY = _loc8_ + utils.Utils.getRandomNumber(-3,3);
      }
   }
   function updateFireClip(clip)
   {
      clip._x += clip.velX;
      clip._y += clip.velY;
      clip.velY += this.GRAVITY;
      clip._alpha -= 3;
      clip._xscale -= 1;
      clip._yscale -= 1;
      if(clip._alpha < 0)
      {
         clip.removeMovieClip();
      }
   }
   function bucketLeak(cameraOffset)
   {
      if(this.mWaterLevelClip._xscale > 0)
      {
         if(this.mLeakCounter > this.mLeakWait)
         {
            if(Math.abs(this.mVelocity.x) < this.MAX_VELOCITY * 0.5)
            {
               this.mLeakWait = utils.Utils.getRandomNumber(40,20) - Math.floor(10 * (Math.abs(this.mVelocity.x) / this.MAX_VELOCITY));
            }
            else
            {
               this.mLeakWait = utils.Utils.getRandomNumber(20,10) - Math.floor(10 * (Math.abs(this.mVelocity.x) / this.MAX_VELOCITY));
            }
            this.mLeakCounter = 0;
            this.createFire(cameraOffset,true);
            this.mWaterLevelClip._xscale -= 0.5;
         }
         else
         {
            this.mLeakCounter = this.mLeakCounter + 1;
         }
         if(Math.abs(this.mRopeVelocity) > 5)
         {
            this.createFire(cameraOffset,true);
            this.mWaterLevelClip._xscale -= 0.5;
         }
      }
   }
   function moveTow()
   {
      var _loc3_ = 6;
      var _loc2_ = 45;
      if(this.mMode != "claw")
      {
         if(this.mWaterLevelClip._xscale < 25)
         {
            _loc3_ = 4;
            _loc2_ = 60;
         }
         else if(this.mWaterLevelClip._xscale < 50)
         {
            _loc3_ = 5;
            _loc2_ = 50;
         }
      }
      else if(this.mHoldingRock)
      {
         _loc3_ = 6.5;
         _loc2_ = 40;
         this.ACCELERATION = this.ROCK_ACCELERATION;
         this.MAX_VELOCITY = 4;
      }
      else
      {
         _loc3_ = 4.5;
         _loc2_ = 55;
         this.ACCELERATION = this.BASE_ACCELERATION;
         this.MAX_VELOCITY = 6;
      }
      if(Math.abs(this.mClip.line._rotation) < _loc2_)
      {
         this.mRopeVelocity += this.mVelocity.x / _loc3_;
      }
      if(this.mClip.line._rotation > 0)
      {
         this.mRopeVelocity -= this.GRAVITY;
      }
      else if(this.mClip.line._rotation < 0)
      {
         this.mRopeVelocity += this.GRAVITY;
      }
      if(Math.abs(this.mClip.line._rotation) < 1 && Math.abs(this.mVelocity.x) < 1)
      {
         this.mRopeVelocity *= 0.8;
         if(this.mRopeVelocity < 0.1)
         {
            this.mRopeVelocity = 0;
         }
      }
      else
      {
         this.mRopeVelocity *= this.FRICTION;
      }
      this.mClip.line._rotation += this.mRopeVelocity;
   }
   function set holdingRock(holdingRock)
   {
      this.mHoldingRock = holdingRock;
   }
}
