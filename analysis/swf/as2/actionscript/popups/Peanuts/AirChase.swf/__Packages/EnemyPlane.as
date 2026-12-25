class EnemyPlane extends Plane
{
   var SMOKE_TRAIL_SIZE;
   var bailout;
   var ceaseFire;
   var checkBulletHit;
   var dispatchEvent;
   var explode;
   var fire;
   var mBailoutTimeout;
   var mBombContainer;
   var mBombs;
   var mClip;
   var mExplodeTimeout;
   var mID;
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
   var MIN_FIRE_DURATION = 300;
   var MAX_FIRE_DURATION = 600;
   var MIN_FIRE_COOLDOWN = 400;
   var MAX_FIRE_COOLDOWN = 800;
   var BOMB_ACCELERATION = 0.08;
   var BOMB_MAX_VELOCITY = 15;
   var BOMB_DAMAGE_RANGE = 200;
   function EnemyPlane(scope, asset, position)
   {
      super(scope,asset,position);
      this.mBombs = new Array();
   }
   function destroy()
   {
      _global.clearTimeout(this.mBailoutTimeout);
      _global.clearTimeout(this.mExplodeTimeout);
      this.removeBombs();
      super.destroy();
   }
   function toString()
   {
      return "EnemyPlane";
   }
   function update()
   {
      super.update();
      if(this.mTarget != null && this.mReadyToFire)
      {
         this.startFiring();
      }
      else if(this.mTarget == null && this.mReadyToFire && super.checkBulletHit(this.mSavedTarget))
      {
         this.startFiring();
      }
      if(this.mFiring)
      {
         if(super.checkBulletHit(this.mTarget))
         {
            this.dispatchEvent({type:"HitPlayer",id:this.mID});
         }
      }
      var _loc4_ = Math.abs(this.mSavedTarget._x - this.mClip._x);
      var _loc3_ = this.mSavedTarget._y - this.mClip._y;
      if(_loc3_ > 25 && _loc4_ < 400)
      {
         this.dropBomb();
      }
      this.updateBombs();
   }
   function setTargetPosition(position)
   {
      super.setTargetPosition(position);
      this.mTarget = null;
   }
   function setTarget(target)
   {
      super.setTarget(target);
      this.mSavedTarget = this.mTarget = target;
   }
   function getTarget()
   {
      return this.mTarget;
   }
   function crash()
   {
      super.crash();
      if(utils.Utils.pickRandomNumber([0,1,2]) == 0)
      {
         if(this.mClip._y < AirChase.GAME_AREA_HEIGHT - 500)
         {
            this.mBailoutTimeout = _global.setTimeout(Delegate.create(this,this.bailout),utils.Utils.getRandomNumber(0,1500));
            this.mExplodeTimeout = _global.setTimeout(Delegate.create(this,this.explode),utils.Utils.getRandomNumber(1500,3000));
         }
         else
         {
            super.bailout();
            super.explode();
         }
      }
   }
   function getBombDamage()
   {
      return this.BOMB_DAMAGE;
   }
   function setBombContainer(clip)
   {
      this.mBombContainer = clip;
   }
   function dropBomb()
   {
      if(this.mBombReady && this.mBombs.length < this.MAX_BOMBS)
      {
         this.mBombReady = false;
         this.createBomb();
         _global.setTimeout(Delegate.create(this,this.bombReady),utils.Utils.getRandomNumber(this.MIN_FIRE_DURATION * 1.5,this.MAX_FIRE_DURATION * 1.5));
      }
   }
   function createBomb()
   {
      var _loc3_ = this.mBombContainer.getNextHighestDepth();
      var _loc2_ = this.mBombContainer.attachMovie(this.BOMB_ASSET,this.BOMB_ASSET + _loc3_,_loc3_);
      _loc2_._xscale = _loc2_._yscale = 50;
      _loc2_._x = this.mClip._x;
      _loc2_._y = this.mClip._y + 20;
      _loc2_.lifeSpan = utils.Utils.getRandomNumber(this.MIN_BOMB_LIFESPAN,this.MAX_BOMB_LIFESPAN);
      _loc2_.lifeTime = 0;
      _loc2_.yVel = 0;
      this.mBombs.push(_loc2_);
   }
   function updateBombs()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.mBombs.length)
      {
         this.updateBomb(this.mBombs[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeBombs()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.mBombs.length)
      {
         this.removeBomb(this.mBombs[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateBomb(bomb)
   {
      if(CollisionDetection.checkForCollision(bomb,this.mSavedTarget))
      {
         this.explodeBomb(bomb);
      }
      else
      {
         if(bomb.lifeTime >= bomb.lifeSpan)
         {
            if(utils.SceneUtils.checkDistanceBetweenClips(bomb,this.mSavedTarget,400))
            {
               this.explodeBomb(bomb);
            }
            else
            {
               this.removeBomb(bomb);
            }
         }
         else
         {
            bomb.lifeTime = bomb.lifeTime + 1;
            if(bomb.yVel < this.BOMB_MAX_VELOCITY)
            {
               bomb.yVel += this.BOMB_ACCELERATION;
            }
            if(bomb._rotation < 90)
            {
               bomb._rotation += bomb.yVel * 0.35;
            }
            bomb._y += bomb.yVel;
         }
         if(bomb._y > AirChase.GAME_AREA_HEIGHT)
         {
            this.removeBomb(bomb);
         }
      }
   }
   function explodeBomb(bomb)
   {
      if(utils.SceneUtils.checkDistanceBetweenClips(bomb,this.mSavedTarget,this.BOMB_DAMAGE_RANGE))
      {
         this.dispatchEvent({type:"BombHitPlayer",id:this.mID});
      }
      Pyro.createExplosion(bomb._x,bomb._y,["trail","trail","trail"],"trail",this.SMOKE_TRAIL_SIZE);
      this.removeBomb(bomb);
   }
   function removeBomb(bomb)
   {
      utils.ArrayUtils.removeElement(bomb,this.mBombs);
      bomb.removeMovieClip();
   }
   function bombReady()
   {
      this.mBombReady = true;
   }
   function startFiring()
   {
      if(this.checkBulletHit(this.mTarget))
      {
         this.mReadyToFire = false;
         this.mFiring = true;
         this.fire();
         _global.setTimeout(Delegate.create(this,this.stopFiring),utils.Utils.getRandomNumber(this.MIN_FIRE_DURATION,this.MAX_FIRE_DURATION));
      }
   }
   function stopFiring()
   {
      this.ceaseFire();
      this.mFiring = false;
      _global.setTimeout(Delegate.create(this,this.readyToFire),utils.Utils.getRandomNumber(this.MIN_FIRE_COOLDOWN,this.MAX_FIRE_COOLDOWN));
   }
   function readyToFire()
   {
      this.mReadyToFire = true;
   }
}
