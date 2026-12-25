class mapElement.ship.Monster extends mapElement.ship.NpcShip
{
   var ACCELERATION;
   var COLLISION_DAMAGE;
   var COLLISION_DAMAGE_FACTOR;
   var DEBUG_MODE;
   var MAXIMUM_TARGET_DISTANCE;
   var MINIMUM_TARGET_DISTANCE;
   var ROTATION_ACCELERATION;
   var SHIP_WIND_DAMPENING;
   var VELOCITY_DAMPENING;
   var addRipple;
   var createBubble;
   var dispatchEvent;
   var mAccelerate;
   var mAcceleration;
   var mAssetFrame;
   var mAssetLoaded;
   var mAttackSlot;
   var mAttackTarget;
   var mColliding;
   var mContainer;
   var mHazardZone;
   var mHitClip;
   var mMaxDamage;
   var mMaxVelocity;
   var mRippleTimer;
   var mRotation;
   var mRotationAcceleration;
   var mRotationVelocity;
   var mSinking;
   var mTarget;
   var mTargetDistanceX;
   var mTargetDistanceY;
   var mTargetRotation;
   var mVelocity;
   var mVelocityX;
   var mVelocityY;
   var mWind;
   var mWindEnabled;
   var pursueTarget;
   var setState;
   function Monster(scope, gridPosition, asset)
   {
      super(scope,gridPosition,asset);
      this.COLLISION_DAMAGE_FACTOR = 0.1;
      this.COLLISION_DAMAGE = 2;
      this.mMaxVelocity = 2;
      this.MINIMUM_TARGET_DISTANCE = 0;
      this.MAXIMUM_TARGET_DISTANCE = 50;
      this.mAssetFrame = utils.Utils.pickRandomNumber([1,2,3]);
      var _loc3_ = [80,80,120,50];
      this.mMaxDamage = _loc3_[this.mAssetFrame];
   }
   function getShipID()
   {
      return this.mAssetFrame + 8;
   }
   function isMonster()
   {
      return true;
   }
   function attackShip(ship, attackSlot)
   {
      this.mAttackTarget = ship;
      this.mAttackSlot = attackSlot;
      this.pursueTarget();
      this.setState(mapElement.ship.NpcShip.STATE_ATTACK);
   }
   function stopAttack()
   {
      this.mAttackTarget = null;
      this.mAttackSlot = null;
      this.setState(mapElement.ship.NpcShip.STATE_IDLE);
   }
   function setHazardZone(isHazardZone)
   {
      this.mHazardZone = isHazardZone;
   }
   function createFlames()
   {
   }
   function updateGraphics()
   {
      if(this.mSinking)
      {
         if(Math.random() < 0.5)
         {
            this.createBubble();
         }
         if(this.mContainer._alpha <= 0)
         {
            this.dispatchEvent({type:"ShipDestroyed",ship:this});
         }
         else
         {
            this.mContainer._alpha -= 2;
         }
      }
      this.mTargetDistanceX = this.mTarget.x - this.mContainer._x;
      this.mTargetDistanceY = this.mTarget.y - this.mContainer._y;
      if(this.mAccelerate && !this.mColliding)
      {
         this.mAcceleration = this.ACCELERATION;
      }
      else
      {
         this.mAcceleration = 0;
      }
      this.mVelocity += this.mAcceleration;
      this.mVelocity *= this.VELOCITY_DAMPENING;
      if(this.mVelocity > this.mMaxVelocity)
      {
         this.mVelocity = this.mMaxVelocity;
      }
      var _loc2_ = Math.atan(this.mTargetDistanceY / this.mTargetDistanceX);
      if(this.mTargetDistanceX >= 0)
      {
         _loc2_ += 3.141592653589793;
      }
      this.mTargetRotation = 180 * _loc2_ / 3.141592653589793;
      var _loc3_ = this.mTargetRotation - this.mRotation;
      if(_loc3_ < -180)
      {
         this.mRotation -= 360;
      }
      else if(_loc3_ > 180)
      {
         this.mRotation += 360;
      }
      _loc3_ = this.mTargetRotation - this.mRotation;
      if(_loc3_ < -5)
      {
         this.mRotationAcceleration = - this.ROTATION_ACCELERATION;
      }
      else if(_loc3_ > 5)
      {
         this.mRotationAcceleration = this.ROTATION_ACCELERATION;
      }
      else
      {
         this.mRotationAcceleration = 0;
      }
      this.mRotationVelocity += this.mRotationAcceleration;
      this.mRotationVelocity *= 0.9;
      this.mRotation += this.mRotationVelocity;
      _loc2_ = 3.141592653589793 * this.mRotation / 180;
      this.mVelocityX = (- this.mVelocity) * Math.cos(_loc2_);
      this.mVelocityY = (- this.mVelocity) * Math.sin(_loc2_);
      var _loc4_;
      if(this.mWindEnabled)
      {
         if(this.mAccelerate && !this.mColliding)
         {
            _loc4_ = this.mVelocity / this.mMaxVelocity;
            this.mVelocityX += this.mWind.x * this.SHIP_WIND_DAMPENING * _loc4_;
            this.mVelocityY += this.mWind.y * this.SHIP_WIND_DAMPENING * _loc4_;
         }
      }
      if(!this.mSinking)
      {
         this.mContainer._x += this.mVelocityX;
         this.mContainer._y += this.mVelocityY;
         this.mContainer._rotation = this.mRotation;
         if(this.DEBUG_MODE)
         {
            this.mContainer.debug._rotation = - this.mRotation;
         }
      }
      this.mRippleTimer += 0.1;
      if(this.mRippleTimer > 0.2 * (5.2 - this.mVelocity) + 0.5)
      {
         this.mRippleTimer = 0;
         this.addRipple();
      }
   }
   function assetLoadComplete(clip)
   {
      trace("Monster :: assetLoadComplete : " + clip);
      clip.gotoAndStop(this.mAssetFrame);
      if(this.mAssetFrame == 3)
      {
         this.MINIMUM_TARGET_DISTANCE = 0;
         this.MAXIMUM_TARGET_DISTANCE = 10;
      }
      this.mAssetLoaded = true;
      this.mHitClip = this.mContainer;
   }
   function getAttackTargetSlotPosition()
   {
      return this.mAttackTarget.getMapPosition();
   }
   function getAttackTargetNode()
   {
      return this.mAttackTarget.getGridPosition();
   }
}
