class horse.Lasso
{
   var dispatchEvent;
   var mContainer;
   var mFlockManager;
   var mLassoAngle;
   var mLassoDraw;
   var mLassoVelocity;
   var mPullTarget;
   var mScope;
   var mSourceTarget;
   var mTargets;
   var mLastTargetPosition = null;
   var mLassoClip = null;
   var mLoopCounter = 0;
   var mLassoRange = 5;
   var mLassoState = 0;
   var mLassoTotalVelocity = 0;
   var mTotalTargets = 0;
   var mPullTime = 0;
   var mFightTime = 0;
   var mLock = false;
   var ROPE_COLOR = 16443318;
   var ROPE_THICKNESS = 3;
   var MAX_RANGE = 80;
   var RANGE_INCREMENT = 4;
   var INIT_RANGE = 5;
   var MIN_VELOCITY = 1;
   var FRICTION = 0.8;
   var LOOP_RATE = 0.2;
   var MAX_TARGETS = 5;
   var MAX_TARGET_DISTANCE = 550;
   var STATE_READY = 0;
   var STATE_LOOP = 1;
   var STATE_THROW = 2;
   var STATE_FIGHT = 3;
   var STATE_PULL = 4;
   function Lasso(scope, sourceTarget, flockManager)
   {
      this.mScope = scope;
      this.mSourceTarget = sourceTarget;
      this.mFlockManager = flockManager;
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.elementInPositionEvent));
      this.mContainer = scope.createEmptyMovieClip("lassoContainer",scope.getNextHighestDepth());
      this.mLassoVelocity = new flash.geom.Point(0,0);
      this.mLassoAngle = new flash.geom.Point(0,0);
      this.mTargets = new Array();
      mx.events.EventDispatcher.initialize(this);
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this.mLock = lockNow;
   }
   function update()
   {
      switch(this.mLassoState)
      {
         case this.STATE_LOOP:
            this.loopLasso();
            this.mLoopCounter = this.mLoopCounter + 1;
            this.drawLasso(this.mLassoClip,true);
            break;
         case this.STATE_THROW:
            this.throwLasso();
            this.drawLasso(this.mLassoClip);
            break;
         case this.STATE_FIGHT:
            this.fightTarget();
            this.drawLasso(this.mPullTarget.getClip());
            break;
         case this.STATE_PULL:
            this.pullLasso();
            this.drawLasso(this.mPullTarget.getClip());
         default:
            return;
      }
   }
   function triggerStateChange()
   {
      if(!this.mLock)
      {
         switch(this.mLassoState)
         {
            case this.STATE_READY:
               this.startLoop();
               break;
            case this.STATE_LOOP:
               this.mLastTargetPosition = null;
               this.startThrow();
               break;
            case this.STATE_THROW:
               this.resetLasso();
               this.startLoop();
               break;
            case this.STATE_PULL:
            case this.STATE_FIGHT:
               this.pullTargetFree();
               this.resetLasso();
            default:
               return;
         }
      }
   }
   function elementInPositionEvent(event)
   {
      if(event.id == this.mPullTarget.getID())
      {
         this.gotTarget();
      }
   }
   function gotTarget()
   {
      this.mPullTime = 0;
      this.mPullTarget = null;
      this.mTotalTargets = this.mTotalTargets + 1;
      this.resetLasso();
   }
   function drawLasso(target, curve)
   {
      var _loc3_;
      var _loc11_;
      var _loc2_;
      var _loc10_;
      var _loc8_;
      var _loc7_;
      var _loc9_;
      var _loc5_;
      var _loc6_;
      if(target)
      {
         this.mLassoDraw.clear();
         this.mLassoDraw.lineStyle(this.ROPE_THICKNESS,this.ROPE_COLOR);
         _loc3_ = this.mSourceTarget.getLassoAnchor();
         _loc11_ = this.mSourceTarget.getClip();
         this.mLassoDraw.moveTo(_loc3_.x,_loc3_.y);
         _loc2_ = new flash.geom.Point();
         _loc10_ = _loc3_;
         _loc8_ = new flash.geom.Point(target._x,target._y);
         _loc7_ = flash.geom.Point.distance(_loc10_,_loc8_);
         _loc9_ = 13;
         _loc5_ = (_loc7_ - _loc9_) / _loc7_;
         _loc2_.x = _loc3_.x + _loc5_ * (target._x - _loc3_.x);
         _loc2_.y = _loc3_.y + _loc5_ * (target._y - _loc3_.y);
         if(curve)
         {
            if(this.mLastTargetPosition == null)
            {
               this.mLastTargetPosition = new flash.geom.Point(_loc2_.x,_loc2_.y);
            }
            _loc6_ = new flash.geom.Point((_loc3_.x + this.mLastTargetPosition.x) / 2,(_loc3_.y + this.mLastTargetPosition.y) / 2);
            this.mLassoDraw.curveTo(_loc6_.x + this.mLassoRange * 0.25 * this.mLassoAngle.x,_loc6_.y + this.mLassoRange * 0.25 * this.mLassoAngle.y,_loc2_.x,_loc2_.y);
            this.mLastTargetPosition = new flash.geom.Point(_loc2_.x,_loc2_.y);
         }
         else
         {
            this.mLassoDraw.lineTo(_loc2_.x,_loc2_.y);
         }
      }
   }
   function loopLasso()
   {
      var _loc3_ = this.mLoopCounter * this.LOOP_RATE;
      var _loc2_ = this.mSourceTarget.getLassoAnchor();
      this.mLassoAngle.x = Math.sin(_loc3_);
      this.mLassoAngle.y = Math.cos(_loc3_);
      this.mLassoClip._x = _loc2_.x + this.mLassoRange * this.mLassoAngle.x;
      this.mLassoClip._y = _loc2_.y + (- this.mLassoRange) * this.mLassoAngle.y;
      if(this.mLassoRange < this.MAX_RANGE)
      {
         this.mLassoRange += this.RANGE_INCREMENT;
      }
   }
   function throwLasso()
   {
      if(this.mLassoTotalVelocity > this.MIN_VELOCITY && utils.SceneUtils.checkDistanceBetweenClips(this.mLassoClip,this.mSourceTarget.getClip(),this.MAX_TARGET_DISTANCE))
      {
         this.mLassoClip._x += this.mLassoTotalVelocity * this.mLassoAngle.x;
         this.mLassoClip._y += (- this.mLassoTotalVelocity) * this.mLassoAngle.y;
         this.mLassoTotalVelocity *= this.FRICTION;
         this.checkHits();
      }
      else
      {
         this.resetLasso();
      }
   }
   function resetLasso()
   {
      this.mLassoVelocity = new flash.geom.Point(0,0);
      this.mLassoAngle = new flash.geom.Point(0,0);
      this.mLassoTotalVelocity = 0;
      this.mLassoRange = this.INIT_RANGE;
      this.mLassoClip.removeMovieClip();
      this.mLassoClip = null;
      this.mLoopCounter = 0;
      this.mLassoDraw.removeMovieClip();
      this.mLassoState = this.STATE_READY;
      this.mPullTarget.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_AVOID);
      this.mPullTarget = null;
   }
   function pullTargetFree()
   {
      this.mPullTarget.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_AVOID);
      this.mPullTarget = null;
   }
   function startLoop()
   {
      var _loc2_ = this.mSourceTarget.getLassoAnchor();
      this.mLassoClip = this.mContainer.attachMovie("lasso","lasso",this.mContainer.getNextHighestDepth(),{_x:_loc2_.x,_y:_loc2_.y});
      this.mLassoDraw = this.mContainer.createEmptyMovieClip("lassoDraw",this.mContainer.getNextHighestDepth());
      this.mLassoState = this.STATE_LOOP;
   }
   function startThrow()
   {
      this.mLassoTotalVelocity = 50;
      this.mLassoVelocity = new flash.geom.Point(this.mLassoAngle.x * this.mLassoTotalVelocity,this.mLassoAngle.y * this.mLassoTotalVelocity);
      this.mLassoState = this.STATE_THROW;
   }
   function targetWithinDistance(target, distance)
   {
      var _loc3_ = this.mSourceTarget.getLassoAnchor();
      var _loc2_ = new flash.geom.Point(target._x,target._y);
      return flash.geom.Point.distance(_loc3_,_loc2_) <= distance;
   }
   function pullLasso()
   {
      if(!this.targetWithinDistance(this.mPullTarget.getClip(),this.MAX_TARGET_DISTANCE))
      {
         this.pullTargetFree();
         this.resetLasso();
      }
      else
      {
         this.mPullTime = this.mPullTime + 1;
      }
   }
   function fightTarget()
   {
      this.mFightTime = this.mFightTime - 1;
      if(!this.targetWithinDistance(this.mPullTarget.getClip(),this.MAX_TARGET_DISTANCE))
      {
         this.pullTargetFree();
         this.resetLasso();
      }
      else if(this.mFightTime < 0)
      {
         this.startPull();
         this.mFightTime = 0;
      }
   }
   function startFight(target)
   {
      if(target.canBringIn())
      {
         this.mFightTime = 5;
         this.mPullTarget = target;
         this.mLassoState = this.STATE_FIGHT;
         this.mPullTarget.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_FIGHT);
      }
      else
      {
         this.mLassoState = this.STATE_READY;
         this.mLassoDraw.clear();
      }
      this.mLassoClip.removeMovieClip();
      this.mLassoClip = null;
      this.dispatchEvent({type:"CaughtTarget",target:this.mPullTarget});
   }
   function startPull()
   {
      this.mLassoState = this.STATE_PULL;
      this.mPullTarget.startPull();
   }
   function checkHits()
   {
      var _loc3_ = this.mFlockManager.getLassoElements();
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = horse.mapElement.Cow(_loc3_[_loc2_]).getClip();
         if(CollisionDetection.checkForCollision(this.mLassoClip,_loc4_))
         {
            this.startFight(_loc3_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
