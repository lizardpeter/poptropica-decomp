class Actor
{
   var CRASH_TARGET_Y;
   var dispatchEvent;
   var mAimTarget;
   var mBuildingManager;
   var mClip;
   var mContainer;
   var mFireContainer;
   var mHitClip;
   var mID;
   var mMapElement;
   var mPosition;
   var mTarget;
   var mTargetClip;
   var mTargetVelocity;
   var mVelocity;
   var mWaypoints;
   var mLocked = false;
   var mPeriod = 0;
   var mMaxPeriod = 10;
   var mAcceleration = 0;
   var mCrashing = false;
   var mNearDeath = false;
   var mMaxVelocity = 0;
   var mTotalDamage = 0;
   var mFiring = false;
   var mScale = 100;
   var mManualAdvance = false;
   var mDamageWait = 0;
   var mLoopNavigation = false;
   var mFollowingWaypoints = false;
   var mCurrentWaypoint = 0;
   var mAutoPilot = false;
   var DAMAGE_WAIT = 31;
   var ROTATE_RATE = 4;
   var DECCELERATION = 0.99;
   var ACCELERATION = 0;
   var MAX_VELOCITY = 0;
   var MIN_VELOCITY = 0.1;
   var GRAVITY = 0.9;
   var MAX_DAMAGE = 100;
   var BULLET_DAMAGE = 1;
   var BASE_SCALE = 30;
   var FRICTION = 0.96;
   var MIN_DISTANCE = 40;
   var FIRE_ASSET = "drop";
   var BASE_MAX_VELOCITY = Actor.prototype.MAX_VELOCITY;
   var BASE_ACCELERATION = Actor.prototype.ACCELERATION;
   function Actor(container, position, asset)
   {
      this.mContainer = container;
      this.mMapElement = new MapElement(container,position,asset);
      trace("Actor :: new Actor :: " + arguments);
      this.mVelocity = new flash.geom.Point(0,0);
      this.mTargetVelocity = new flash.geom.Point(0,0);
      this.CRASH_TARGET_Y = Game.GAME_AREA_HEIGHT + 750;
      caurina.transitions.properties.ColorShortcuts.init();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      delete this.mPosition;
      delete this.mContainer;
      this.mFireContainer.removeMovieClip();
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.remove();
      this.mMapElement.destroy();
   }
   function create()
   {
      this.display(this.mContainer);
      this.mMaxVelocity = this.MAX_VELOCITY;
      this.mAcceleration = this.ACCELERATION;
      this.mHitClip = this.mClip.art;
   }
   function toString()
   {
      return "Actor : " + this.mClip;
   }
   function setBuildingManager(manager)
   {
      this.mBuildingManager = manager;
   }
   function update(cameraOffset)
   {
      if(this.mDamageWait > 0)
      {
         this.mDamageWait--;
      }
      if(!this.mLocked)
      {
         this.fly();
         this.mClip._x += this.mVelocity.x;
         this.mClip._y += this.mVelocity.y;
      }
      if(this.mCrashing)
      {
         if(this.mClip._y > this.CRASH_TARGET_Y)
         {
            this.crashed();
         }
      }
      this.mBuildingManager.checkHits(this);
   }
   function fly()
   {
      var _loc3_;
      var _loc2_;
      var _loc4_;
      if(this.mAutoPilot)
      {
         _loc4_ = this.mTarget;
         if(this.mTargetClip)
         {
            _loc4_ = new flash.geom.Point(this.mTargetClip._x,this.mTargetClip._y);
         }
         _loc3_ = _loc4_.x - this.mClip._x;
         _loc2_ = _loc4_.y - this.mClip._y;
         if(Math.abs(_loc3_) < 100 && Math.abs(_loc2_) <= 100)
         {
            this.reachedTarget();
         }
      }
      else
      {
         _loc3_ = this.mContainer._xmouse - this.mClip._x;
         _loc2_ = this.mContainer._ymouse - this.mClip._y;
      }
      this.mMaxVelocity = this.MAX_VELOCITY;
      if(Math.abs(_loc3_) + Math.abs(_loc2_) < 220)
      {
         this.mMaxVelocity = Math.round(this.MAX_VELOCITY * 0.6);
         if(Math.abs(_loc3_) + Math.abs(_loc2_) < 150)
         {
            this.mMaxVelocity = Math.round(this.MAX_VELOCITY * 0.35);
         }
      }
      if(Math.abs(_loc3_) > this.MIN_DISTANCE)
      {
         if(_loc3_ > 0)
         {
            if(this.mVelocity.x < this.mMaxVelocity)
            {
               this.mVelocity.x += this.ACCELERATION;
            }
         }
         else if(_loc3_ < 0)
         {
            if(this.mVelocity.x > - this.mMaxVelocity)
            {
               this.mVelocity.x -= this.ACCELERATION;
            }
         }
      }
      if(Math.abs(_loc2_) > this.MIN_DISTANCE)
      {
         if(_loc2_ > 0)
         {
            if(this.mVelocity.y < this.mMaxVelocity)
            {
               this.mVelocity.y += this.ACCELERATION;
            }
         }
         else if(_loc2_ < 0)
         {
            if(this.mVelocity.y > - this.mMaxVelocity)
            {
               this.mVelocity.y -= this.ACCELERATION;
            }
         }
      }
      this.mVelocity.x *= this.FRICTION;
      this.mVelocity.y *= this.FRICTION;
      this.mClip._x += this.mVelocity.x;
      this.mClip._y += this.mVelocity.y;
      if(Math.abs(this.mVelocity.x) > this.MAX_VELOCITY * 0.8)
      {
         this.mClip.balloon._rotation = this.MAX_VELOCITY * (this.mVelocity.x / Math.abs(this.mVelocity.x)) * 1.8;
      }
      else
      {
         this.mClip.balloon._rotation = Math.round(this.mVelocity.x * 1.8);
      }
      if(this.mVelocity.x < 0)
      {
         this.setDirection(-1);
      }
      else
      {
         this.setDirection(1);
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
   function setScale(scale)
   {
      this.mScale = scale;
   }
   function display(scope)
   {
      this.mClip = this.mMapElement.displayExternalAsset(scope,Delegate.create(this,this.assetLoaded));
   }
   function crash()
   {
      if(!this.mCrashing)
      {
         this.mCrashing = true;
         this.dive();
      }
   }
   function dive()
   {
      this.moveToTarget(new flash.geom.Point(this.mClip._x,this.CRASH_TARGET_Y));
   }
   function explode()
   {
      this.crashed();
   }
   function checkAimTarget(target, basic)
   {
      if(basic)
      {
         return this.mAimTarget.hitTest(target);
      }
      return CollisionDetection.checkForCollision(this.mAimTarget,target);
   }
   function checkBulletHit(target, basic)
   {
      if(basic)
      {
         return this.mFireContainer.hitTest(target);
      }
      return CollisionDetection.checkForCollision(this.mFireContainer,target);
   }
   function checkHit(bullet)
   {
      return CollisionDetection.checkForCollision(bullet,this.mHitClip);
   }
   function takeDamage(damage)
   {
      if(this.mDamageWait <= 0)
      {
         this.mDamageWait = this.DAMAGE_WAIT;
         this.mTotalDamage += damage;
         if(!this.mCrashing)
         {
            if(this.mTotalDamage >= this.MAX_DAMAGE)
            {
               this.dispatchEvent({type:"MaxDamage",id:this.mID});
            }
         }
         if(!this.mNearDeath)
         {
            if(this.mTotalDamage > this.MAX_DAMAGE * 0.7)
            {
               this.mNearDeath = true;
               caurina.transitions.Tweener.addTween(this.mClip,{time:0.1,_color_redOffset:200});
            }
            else if(!caurina.transitions.Tweener.isTweening(this.mClip))
            {
               caurina.transitions.Tweener.addTween(this.mClip,{time:0.1,_color_redOffset:200});
               caurina.transitions.Tweener.addTween(this.mClip,{delay:0.1,time:0.25,_color_redOffset:0});
            }
         }
         return true;
      }
      return false;
   }
   function getHitClip()
   {
      return this.mClip;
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
   function setMaxDamage(value)
   {
      this.MAX_DAMAGE = value;
   }
   function setBulletDamage(value)
   {
      this.BULLET_DAMAGE = value;
   }
   function endAutoPilot()
   {
      this.mAutoPilot = false;
      this.mTarget = null;
   }
   function followWayPoints(points, loop, manualAdvance)
   {
      this.mWaypoints = points;
      this.mLoopNavigation = loop;
      this.mFollowingWaypoints = true;
      this.mManualAdvance = manualAdvance;
      this.mCurrentWaypoint = 0;
      this.moveToNextWaypoint();
   }
   function moveToTarget(position)
   {
      this.mAutoPilot = true;
      this.mTarget = position;
      this.mTargetClip = null;
   }
   function setTargetClip(clip)
   {
      this.mAutoPilot = true;
      this.mTargetClip = clip;
      this.mTarget = null;
   }
   function getTargetClip()
   {
      return this.mTargetClip;
   }
   function moveToNextWaypoint()
   {
      if(this.mCurrentWaypoint < this.mWaypoints.length)
      {
         this.moveToTarget(this.mWaypoints[this.mCurrentWaypoint]);
         this.mCurrentWaypoint++;
      }
   }
   function assetLoaded()
   {
      this.mClip.swapDepths(this.mContainer.getNextHighestDepth());
      var _loc2_ = this.mContainer.getNextHighestDepth();
      this.mAimTarget = this.mClip;
      this.mFireContainer = this.mContainer.createEmptyMovieClip("fireContainer" + _loc2_,_loc2_);
   }
   function reachedTarget()
   {
      if(this.mFollowingWaypoints)
      {
         if(this.mCurrentWaypoint < this.mWaypoints.length)
         {
            this.mTarget = null;
            if(!this.mManualAdvance)
            {
               this.moveToNextWaypoint();
            }
            this.dispatchEvent({type:"ReachedTarget",id:this.mID});
         }
         else
         {
            this.mFollowingWaypoints = false;
            this.mTarget = null;
            if(this.mLoopNavigation)
            {
               this.followWayPoints(this.mWaypoints);
            }
            this.dispatchEvent({type:"ReachedFinalWaypoint",id:this.mID});
         }
      }
      else
      {
         this.dispatchEvent({type:"ReachedTarget",id:this.mID});
      }
   }
   function setDirection(direction)
   {
      var _loc2_ = this.mClip.balloon;
      if(!caurina.transitions.Tweener.isTweening(_loc2_))
      {
         if(direction > 0 && _loc2_._xscale != this.mScale)
         {
            caurina.transitions.Tweener.addTween(_loc2_,{time:0.25,transition:"easeInSine",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(_loc2_,{delay:0.25,time:0,transition:"linear",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(_loc2_,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:this.mScale});
         }
         else if(direction < 0 && _loc2_._xscale != - this.mScale)
         {
            caurina.transitions.Tweener.addTween(_loc2_,{time:0.25,transition:"easeInSine",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(_loc2_,{delay:0.25,time:0,transition:"linear",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(_loc2_,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:- this.mScale});
         }
      }
   }
   function crashed()
   {
      this.dispatchEvent({type:"Crash",id:this.mID});
   }
   function get damage()
   {
      return this.mTotalDamage / this.MAX_DAMAGE;
   }
}
