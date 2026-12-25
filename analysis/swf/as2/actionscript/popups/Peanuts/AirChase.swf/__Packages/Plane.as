class Plane
{
   var CRASH_TARGET_Y;
   var camera;
   var dispatchEvent;
   var mAsset;
   var mBulletHitClip;
   var mClip;
   var mGunFireClip;
   var mHitClip;
   var mID;
   var mMouseRotate;
   var mPosition;
   var mScope;
   var mTargetVelocity;
   var mTrailID;
   var mVelocity;
   var mGunOverheat = false;
   var mGunTemperature = 0;
   var GUN_COOL_RATE = 0.5;
   var GUN_HEAT_RATE = 1;
   var GUN_MAX_TEMPERATURE = 50;
   var mLocked = false;
   var mPeriod = 0;
   var mMaxPeriod = 10;
   var mAcceleration = 0;
   var mCrashing = false;
   var mBailedOut = false;
   var mSmallExplosionCounter = 0;
   var mTotalVelocity = 0;
   var mMaxVelocity = 0;
   var mSettle = false;
   var mTotalDamage = 0;
   var mAfterburnerActive = false;
   var mFiring = false;
   var SMOKE_TRAIL_INIT_ALPHA = 100;
   var SMOKE_TRAIL_SIZE = 175;
   var ROTATE_RATE = 4;
   var DECCELERATION = 0.99;
   var ACCELERATION = 0.5;
   var SETTLE_DECAY = 0.75;
   var MAX_VELOCITY = 15;
   var MIN_VELOCITY = 0.1;
   var GRAVITY = 0.1;
   var MAX_DAMAGE = 100;
   var BULLET_DAMAGE = 1;
   var SMALL_EXPLOSION_WAIT = 10;
   var AFTERBURNER_MAX_VELOCITY = 30;
   var AFTERBURNER_ACCELERATION = 2;
   var BASE_MAX_VELOCITY = Plane.prototype.MAX_VELOCITY;
   var BASE_ACCELERATION = Plane.prototype.ACCELERATION;
   var PLANE_PARTS = ["planeParts1","planeParts2","planeParts3","planeParts4","planeParts5","planeParts6"];
   var PARACHUTE_ASSET = "parachute";
   function Plane(scope, asset, position)
   {
      trace("Plane :: Creating Plane : " + arguments);
      this.mScope = scope;
      this.mAsset = asset;
      this.mPosition = position;
      this.mVelocity = new flash.geom.Point(0,0);
      this.mTargetVelocity = new flash.geom.Point(0,0);
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      this.CRASH_TARGET_Y = AirChase.GAME_AREA_HEIGHT + 500;
      this.create();
   }
   function destroy()
   {
      Pyro.removeTrail(this.mTrailID);
      delete this.mPosition;
      delete this.mScope;
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.remove();
   }
   function toString()
   {
      return "Plane";
   }
   function update()
   {
      this.fly();
      this.mClip._x += this.mVelocity.x;
      this.mClip._y += this.mVelocity.y;
      if(this.mCrashing)
      {
         if(this.mClip._y > this.CRASH_TARGET_Y)
         {
            this.crashed();
         }
      }
      if(this.mSmallExplosionCounter < this.SMALL_EXPLOSION_WAIT)
      {
         this.mSmallExplosionCounter++;
      }
   }
   function fire()
   {
      if(!this.mCrashing && !this.mGunOverheat)
      {
         this.mFiring = true;
         this.showMuzzleFlash(true);
         return true;
      }
      return false;
   }
   function ceaseFire()
   {
      this.mFiring = false;
      this.showMuzzleFlash(false);
   }
   function boost()
   {
      if(this.mTotalVelocity < this.mMaxVelocity)
      {
         this.mTotalVelocity += this.mAcceleration;
      }
      else if(this.mTotalVelocity > this.mMaxVelocity)
      {
         this.mTotalVelocity -= this.mAcceleration;
      }
   }
   function fly()
   {
      this.mMouseRotate.update();
      this.updateMaxVelocity(this.mClip._rotation);
      this.boost();
      this.mTargetVelocity.x = Math.sin(this.mClip._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mClip._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      if(Math.abs(this.mVelocity.x - this.mTargetVelocity.x) > this.MIN_VELOCITY)
      {
         if(this.mVelocity.x > this.mTargetVelocity.x)
         {
            this.mVelocity.x -= this.mAcceleration;
         }
         else if(this.mVelocity.x < this.mTargetVelocity.x)
         {
            this.mVelocity.x += this.mAcceleration;
         }
      }
      if(Math.abs(this.mVelocity.y - this.mTargetVelocity.y) > this.MIN_VELOCITY)
      {
         if(this.mVelocity.y > this.mTargetVelocity.y)
         {
            this.mVelocity.y -= this.mAcceleration;
         }
         else if(this.mVelocity.y < this.mTargetVelocity.y)
         {
            this.mVelocity.y += this.mAcceleration;
         }
      }
   }
   function setVelocity(x, y)
   {
      this.mVelocity.x = x;
      this.mVelocity.y = y;
   }
   function setRotation(rotation)
   {
      this.mClip._rotation = rotation;
   }
   function getPosition()
   {
      return new flash.geom.Point(this.mClip._x,this.mClip._y);
   }
   function setPosition(x, y)
   {
      this.mClip._x = x;
      this.mClip._y = y;
   }
   function restoreClipPosition()
   {
      this.mClip._x = this.mPosition.x;
      this.mClip._y = this.mPosition.y;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function isCrashing()
   {
      return this.mCrashing;
   }
   function getVelocity()
   {
      return this.mVelocity;
   }
   function getTotalVelocity()
   {
      return this.mTotalVelocity;
   }
   function getBulletDamage()
   {
      return this.BULLET_DAMAGE;
   }
   function getClip()
   {
      return this.mClip;
   }
   function lock()
   {
      this.mLocked = true;
   }
   function unlock()
   {
      this.mLocked = false;
   }
   function isLocked()
   {
      return this.mLocked;
   }
   function display(scope, fit, position)
   {
      var _loc3_ = this.mScope.getNextHighestDepth();
      var _loc2_ = scope.attachMovie(this.mAsset,this.mAsset + _loc3_,_loc3_);
      if(position)
      {
         _loc2_._x = this.mPosition.x;
         _loc2_._y = this.mPosition.y;
      }
      return _loc2_;
   }
   function create()
   {
      this.mClip = this.display(this.mScope,true,true);
      this.mMouseRotate = new MouseRotate(this.mScope,this.mClip,this.ROTATE_RATE);
      this.mGunFireClip = this.mClip.muzzleFlash;
      this.mBulletHitClip = this.mClip.bulletHit;
      this.mBulletHitClip._alpha = 0;
      this.mHitClip = this.mClip.art;
      this.showMuzzleFlash(false);
      this.createSmokeTrail();
   }
   function crash()
   {
      if(!this.mCrashing)
      {
         this.mCrashing = true;
         this.ceaseFire();
         this.stopAfterburner();
         this.dive();
      }
   }
   function dive()
   {
      this.setTargetPosition(new flash.geom.Point(this.mClip._x,this.CRASH_TARGET_Y));
   }
   function explode()
   {
      Pyro.createExplosion(this.mClip._x,this.mClip._y,this.PLANE_PARTS,"trail",this.SMOKE_TRAIL_SIZE);
      this.crashed();
   }
   function bailout()
   {
      if(!this.mBailedOut)
      {
         this.mBailedOut = true;
         this.mHitClip.gotoAndStop("destroyed");
         this.dispatchEvent({type:"BailOut",x:this.mClip._x,y:this.mClip._y,asset:this.PARACHUTE_ASSET});
      }
   }
   function checkBulletHit(target)
   {
      return CollisionDetection.checkForCollision(this.mBulletHitClip,target);
   }
   function checkHit(bullet)
   {
      return CollisionDetection.checkForCollision(bullet,this.mHitClip);
   }
   function takeDamage(damage)
   {
      this.mTotalDamage += damage;
      var _loc4_ = Pyro.COLOR_BLACK;
      var _loc2_;
      if(!this.mCrashing)
      {
         _loc2_ = 2;
         if(this.mTotalDamage >= this.MAX_DAMAGE)
         {
            this.dispatchEvent({type:"MaxDamage",id:this.mID});
         }
         else if(this.mTotalDamage > this.MAX_DAMAGE * 0.75)
         {
            _loc2_ = 10;
            Pyro.updateTrail(this.mTrailID,Pyro.COLOR_ORANGE,this.SMOKE_TRAIL_INIT_ALPHA,this.SMOKE_TRAIL_SIZE * 2,_loc2_,{_alpha:0,time:1,_color:Pyro.COLOR_RED,transition:"linear",_xscale:300,_yscale:300});
         }
         else if(this.mTotalDamage > this.MAX_DAMAGE * 0.5)
         {
            _loc2_ = 8;
            Pyro.updateTrail(this.mTrailID,Pyro.COLOR_RED,this.SMOKE_TRAIL_INIT_ALPHA,this.SMOKE_TRAIL_SIZE * 1.5,_loc2_,{_alpha:0,time:1,_color:Pyro.COLOR_BLACK,transition:"linear",_xscale:250,_yscale:250});
         }
         else if(this.mTotalDamage > this.MAX_DAMAGE * 0.25)
         {
            _loc2_ = 5;
            Pyro.updateTrail(this.mTrailID,Pyro.COLOR_WHITE,this.SMOKE_TRAIL_INIT_ALPHA,this.SMOKE_TRAIL_SIZE * 1.25,_loc2_,{_alpha:0,time:0.75,_color:Pyro.COLOR_BLACK,transition:"linear",_xscale:225,_yscale:225});
         }
      }
      else if(this.mTotalDamage >= this.MAX_DAMAGE * 1.75)
      {
         this.bailout();
         this.explode();
      }
      var _loc10_ = this.camera.getClipOffset();
      var _loc3_ = {x:this.mClip._x + utils.Utils.getRandomNumber(-20,20),y:this.mClip._y + utils.Utils.getRandomNumber(-20,20)};
      if(this.mSmallExplosionCounter >= this.SMALL_EXPLOSION_WAIT)
      {
         this.mSmallExplosionCounter = 0;
         Pyro.createSmallExplosion(_loc3_.x,_loc3_.y,_loc4_);
      }
   }
   function getHitClip()
   {
      return this.mHitClip;
   }
   function getGunTemperature()
   {
      return this.mGunTemperature / this.GUN_MAX_TEMPERATURE;
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function setMaxVelocity(velocity)
   {
      this.BASE_MAX_VELOCITY = this.MAX_VELOCITY = velocity;
   }
   function setAcceleration(acc)
   {
      this.BASE_ACCELERATION = this.ACCELERATION = acc;
   }
   function setRotationRate(rate)
   {
      this.ROTATE_RATE = rate;
      this.mMouseRotate.setRotationRate(this.ROTATE_RATE);
   }
   function setMaxDamage(value)
   {
      this.MAX_DAMAGE = value;
   }
   function setBulletDamage(value)
   {
      this.BULLET_DAMAGE = value;
   }
   function setTargetPosition(position)
   {
      this.mMouseRotate.setRotationTargetPosition(position);
   }
   function setTarget(target)
   {
      this.mMouseRotate.setRotationTarget(target);
   }
   function startAfterburner()
   {
      if(!this.mCrashing && !this.mGunOverheat)
      {
         this.mAfterburnerActive = true;
         this.MAX_VELOCITY = this.AFTERBURNER_MAX_VELOCITY;
         this.ACCELERATION = this.AFTERBURNER_ACCELERATION;
      }
   }
   function stopAfterburner()
   {
      this.mAfterburnerActive = false;
      this.MAX_VELOCITY = this.BASE_MAX_VELOCITY;
      this.ACCELERATION = this.BASE_ACCELERATION;
   }
   function showMuzzleFlash(showNow)
   {
      this.mGunFireClip._visible = showNow;
      if(showNow)
      {
         this.mGunFireClip.play();
      }
      else
      {
         this.mGunFireClip.stop();
      }
   }
   function crashed()
   {
      this.dispatchEvent({type:"Crash",id:this.mID});
   }
   function createSmokeTrail()
   {
      var _loc2_ = 2;
      this.mTrailID = Pyro.createTrail(this.mClip.smoke,Pyro.COLOR_WHITE,this.SMOKE_TRAIL_INIT_ALPHA,this.SMOKE_TRAIL_SIZE,_loc2_,{_alpha:0,time:0.75,transition:"linear",_xscale:200,_yscale:200,_rotation:360},"trail");
   }
   function updateMaxVelocity(rotation)
   {
      if(rotation > 180)
      {
         rotation -= 360;
      }
      else if(rotation < -180)
      {
         rotation += 360;
      }
      var _loc2_ = (180 - (180 - Math.abs(rotation))) / 180;
      if(_loc2_ < 0.6)
      {
         _loc2_ = 0.6;
      }
      this.mMaxVelocity = this.MAX_VELOCITY * _loc2_;
      this.mAcceleration = this.ACCELERATION * _loc2_;
   }
   function heatGun()
   {
      this.mGunTemperature += this.GUN_HEAT_RATE;
      if(this.mGunTemperature >= this.GUN_MAX_TEMPERATURE)
      {
         this.mGunOverheat = true;
         this.ceaseFire();
         this.stopAfterburner();
      }
   }
   function coolGun()
   {
      if(this.mGunTemperature > 0)
      {
         this.mGunTemperature -= this.GUN_COOL_RATE;
      }
      if(this.mGunTemperature <= 0 && this.mGunOverheat)
      {
         this.mGunOverheat = false;
      }
   }
}
