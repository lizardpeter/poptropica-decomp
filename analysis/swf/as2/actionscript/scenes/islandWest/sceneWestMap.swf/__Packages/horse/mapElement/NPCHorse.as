class horse.mapElement.NPCHorse extends horse.mapElement.Cow
{
   var STATE_RUN;
   var STATE_WALK;
   var dispatchEvent;
   var mContainer;
   var mID;
   var mInitRiderScale;
   var mPursuitRange;
   var mPursuitTarget;
   var mState;
   var mStateFrames;
   var mWaypoints;
   var GRAPHICS_UPDATE_RATE_WALK = 0.25;
   var GRAPHICS_UPDATE_RATE_RUN = 0.4;
   var mVisionRange = 100;
   var mVisionTarget = null;
   var mFollowingWaypoints = false;
   var mGraphicsUpdate = 0;
   var mLoopNavigation = false;
   var mCurrentWaypoint = 0;
   var mUseColorFilter = 0;
   var mCanBringIn = false;
   function NPCHorse(scope, position, asset, canCorral, useColorFilter)
   {
      super(scope,position,asset,canCorral);
      if(useColorFilter == undefined)
      {
         useColorFilter = 0;
      }
      this.mUseColorFilter = useColorFilter;
      super.setCanJump(true);
      this.mStateFrames = ["idle","idle","run","walk","walk"];
      mx.events.EventDispatcher.initialize(this);
   }
   function canBringIn()
   {
      return this.mCanBringIn;
   }
   function setTargetVisionRange(target, range)
   {
      trace("mVisionTarget : " + this.mVisionTarget);
      this.mVisionTarget = target;
      this.mVisionRange = range;
   }
   function setTargetPursuitRange(target, range)
   {
      this.mPursuitTarget = target;
      this.mPursuitRange = range;
   }
   function startPull()
   {
      if(this.mCanBringIn)
      {
         super.startPull();
      }
   }
   function setBehaviorState(state)
   {
      if(state != horse.mapElement.Cow.BEHAVIOR_STATE_FIGHT || this.mCanBringIn)
      {
         super.setBehaviorState(state);
      }
   }
   function update()
   {
      super.update();
      if(this.mVisionTarget != null)
      {
         if(utils.SceneUtils.checkDistanceBetweenClips(this.mContainer,this.mVisionTarget,this.mVisionRange))
         {
            this.mVisionTarget = null;
            this.dispatchEvent({type:"TargetVisible",id:this.mID,target:this});
         }
      }
      if(this.mPursuitTarget != null)
      {
         if(!utils.SceneUtils.checkDistanceBetweenClips(this.mContainer,this.mPursuitTarget,this.mPursuitRange))
         {
            this.mPursuitTarget = null;
            this.dispatchEvent({type:"LostSightOfTarget",id:this.mID});
         }
      }
   }
   function followWayPoints(points, loop)
   {
      this.mWaypoints = points;
      this.mLoopNavigation = loop;
      this.mFollowingWaypoints = true;
      this.mCurrentWaypoint = 0;
      this.reachedTarget();
   }
   function reachedTarget()
   {
      super.reachedTarget();
      if(this.mFollowingWaypoints)
      {
         if(this.mCurrentWaypoint < this.mWaypoints.length)
         {
            super.moveToTarget(this.mWaypoints[this.mCurrentWaypoint]);
            this.mCurrentWaypoint = this.mCurrentWaypoint + 1;
         }
         else
         {
            this.mFollowingWaypoints = false;
            this.dispatchEvent({type:"ReachedFinalWaypoint",id:this.mID});
            if(this.mLoopNavigation)
            {
               this.followWayPoints(this.mWaypoints);
            }
         }
      }
   }
   function updateState()
   {
      super.updateState();
      var _loc3_;
      if(this.mState == this.STATE_RUN)
      {
         this.mGraphicsUpdate += this.GRAPHICS_UPDATE_RATE_RUN;
         _loc3_ = Math.sin(this.mGraphicsUpdate);
         this.mContainer.player._y = _loc3_ * 2;
         this.mContainer.player.hat._y = _loc3_ * 4;
         this.mContainer.player._xscale = this.mContainer.player._yscale = this.mInitRiderScale + _loc3_ * 2;
         this.mContainer.player.hat._yscale = this.mInitRiderScale + _loc3_ * 4;
         this.mContainer.reins._yscale = this.mInitRiderScale + _loc3_ * 22;
      }
      else if(this.mState == this.STATE_WALK)
      {
         this.mGraphicsUpdate += this.GRAPHICS_UPDATE_RATE_WALK;
         _loc3_ = Math.sin(this.mGraphicsUpdate);
         this.mContainer.player._y = _loc3_;
         this.mContainer.player.hat._y = _loc3_ * 2;
         this.mContainer.player._xscale = this.mContainer.player._yscale = this.mInitRiderScale + _loc3_;
         this.mContainer.player.hat._yscale = this.mInitRiderScale + _loc3_ * 2;
         this.mContainer.reins._yscale = this.mInitRiderScale + _loc3_ * 20;
      }
      else if(this.mGraphicsUpdate != 0)
      {
         this.mGraphicsUpdate = 0;
         this.resetPlayer();
      }
   }
   function assetLoadComplete(clip)
   {
      super.assetLoadComplete(clip);
      this.mContainer.colorFilters1._visible = this.mContainer.colorFilters2._visible = this.mContainer.colorFilters3._visible = this.mContainer.colorFilters4._visible = false;
      if(this.mUseColorFilter > 0)
      {
         this.mContainer.filters = this.mContainer["colorFilters" + this.mUseColorFilter].filters;
      }
   }
   function resetPlayer()
   {
      this.mContainer.player._xscale = this.mContainer.player._yscale = this.mInitRiderScale;
      this.mContainer.player.hat._yscale = 100;
      this.mContainer.player._x = this.mContainer.player._y = 0;
      this.mContainer.reins._yscale = 100;
   }
   function setCanBringIn(can)
   {
      this.mCanBringIn = can;
   }
}
