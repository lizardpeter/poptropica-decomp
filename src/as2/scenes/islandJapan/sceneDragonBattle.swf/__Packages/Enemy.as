class Enemy extends Actor
{
   var mTarget = null;
   var mSavedTarget = null;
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
   function Enemy(scope, position, asset) /*: 8 7 6 5 */
   {
      super(scope, position, asset);
      this.SEGMENT_DATA = new Array({asset: "enemy_segment1", size: 28, intersection: false}, {asset: "enemy_segment2", size: 28, intersection: true}, {asset: "enemy_segment_frontleg", size: 28, intersection: false}, {asset: "enemy_segment2", size: 28, intersection: true}, {asset: "enemy_segment1", size: 28, intersection: false}, {asset: "enemy_segment2", size: 28, intersection: true}, {asset: "enemy_segment1", size: 28, intersection: false}, {asset: "enemy_segment3", size: 28, intersection: true}, {asset: "enemy_segment_rearleg", size: 28, intersection: false}, {asset: "enemy_segment4", size: 18, intersection: true}, {asset: "enemy_segment5", size: 15, intersection: false}, {asset: "enemy_segment6", size: 18, intersection: true}, {asset: "enemy_tail", size: 14, intersection: false});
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
   function update(cameraOffset) /*: 7 6 */
   {
      super.update(cameraOffset);
      var _loc3_ = this.mSavedTarget.getHitClip();
      if(this.mReadyToFire)
      {
         if(this.mBuildingTarget != null)
         {
            if(super.checkAimTarget(this.mBuildingTarget.getClip(), true))
            {
               this.startFiring();
            }
         }
         else if(super.checkAimTarget(_loc3_))
         {
            this.startFiring();
         }
      }
      if(this.mFiring)
      {
         if(super.checkBulletHit(_loc3_))
         {
            this.dispatchEvent({type: "HitPlayer", id: this.mID});
         }
      }
   }
   function getTargetBuilding()
   {
      return this.mBuildingTarget;
   }
   function setTargetPosition(position)
   {
      super.setTargetPosition(position);
      this.mTarget = null;
      this.mBuildingTarget = null;
   }
   function setTarget(target)
   {
      super.setTarget(target.getClip());
      this.mSavedTarget = this.mTarget = target;
      this.mBuildingTarget = null;
   }
   function getTarget()
   {
      return this.mTarget;
   }
   function crash()
   {
      super.crash();
   }
   function setBuildingTarget(building)
   {
      this.mBuildingTarget = building;
      var _loc3_ = building.getClip();
      var _loc4_ = new flash.geom.Point(_loc3_._x + _loc3_._parent._x + _loc3_._parent._parent._x, _loc3_._y + _loc3_._parent._y + _loc3_._parent._parent._y);
      super.setTargetPosition(_loc4_);
   }
   function startFiring()
   {
      this.mReadyToFire = false;
      this.mFiring = true;
      this.fire();
      _global.setTimeout(Delegate.create(this, this.stopFiring), utils.Utils.getRandomNumber(this.MIN_FIRE_DURATION, this.MAX_FIRE_DURATION));
   }
   function stopFiring()
   {
      this.ceaseFire();
      this.mFiring = false;
      _global.setTimeout(Delegate.create(this, this.readyToFire), utils.Utils.getRandomNumber(this.MIN_FIRE_COOLDOWN, this.MAX_FIRE_COOLDOWN));
   }
   function readyToFire()
   {
      this.mReadyToFire = true;
   }
}
