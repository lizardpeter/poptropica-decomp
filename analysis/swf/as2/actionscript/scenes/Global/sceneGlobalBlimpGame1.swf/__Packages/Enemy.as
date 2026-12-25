class Enemy extends Actor
{
   var dispatchEvent;
   var mBuildingTarget;
   var mClip;
   var mID;
   var mSavedTarget;
   var mFiring = false;
   var mReadyToFire = true;
   var mBombReady = true;
   var BOMB_ASSET = "bomb";
   var MIN_BOMB_LIFESPAN = 250;
   var MAX_BOMB_LIFESPAN = 500;
   var MAX_BOMBS = 15;
   var BOMB_DAMAGE = 85;
   var MIN_FIRE_DURATION = 600;
   var MAX_FIRE_DURATION = 1600;
   var MIN_FIRE_COOLDOWN = 150;
   var MAX_FIRE_COOLDOWN = 600;
   var BOMB_ACCELERATION = 0.08;
   var BOMB_MAX_VELOCITY = 15;
   var BOMB_DAMAGE_RANGE = 200;
   function Enemy(scope, position, asset)
   {
      super(scope,position,asset);
      this.FIRE_ASSET = "enemyFire";
      this.GRAVITY = 0;
   }
   function destroy()
   {
      super.destroy();
   }
   function toString()
   {
      return "Enemy";
   }
   function update(cameraOffset)
   {
      super.update(cameraOffset);
      if(this.mFiring)
      {
         if(super.checkBulletHit(this.mSavedTarget))
         {
            this.dispatchEvent({type:"HitPlayer",id:this.mID});
         }
      }
   }
   function getTargetBuilding()
   {
      return this.mBuildingTarget;
   }
   function moveToTarget(position)
   {
      super.moveToTarget(position);
      this.mBuildingTarget = null;
   }
   function crash()
   {
      super.crash();
   }
   function setBuildingTarget(building)
   {
      this.mBuildingTarget = building;
      var _loc3_ = building.getClip();
      var _loc4_ = new flash.geom.Point(_loc3_._x + _loc3_._parent._x + _loc3_._parent._parent._x,_loc3_._y + _loc3_._parent._y + _loc3_._parent._parent._y);
      super.moveToTarget(_loc4_);
   }
   function setTargetClip(clip)
   {
      super.setTargetClip(clip);
      this.mSavedTarget = clip;
   }
   function readyToFire()
   {
      this.mReadyToFire = true;
   }
   function setDirection(direction)
   {
   }
   function assetLoaded()
   {
      super.assetLoaded();
      this.mClip.balloon.chargeBall1._alpha = this.mClip.balloon.chargeBall1._xscale = this.mClip.balloon.chargeBall1._yscale = 0;
      this.mClip.balloon.chargeBall2._alpha = this.mClip.balloon.chargeBall2._xscale = this.mClip.balloon.chargeBall2._yscale = 0;
   }
}
