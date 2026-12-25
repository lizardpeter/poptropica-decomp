class horse.mapElement.Cow extends shared.mapElement.MapElement
{
   var STATE_IDLE = 0;
   var STATE_FEED = 1;
   var STATE_RUN = 2;
   var STATE_WALK = 3;
   var STATE_STRUGGLE = 4;
   var STATE_JUMP = 5;
   static var BEHAVIOR_STATE_AVOID = 0;
   static var BEHAVIOR_STATE_FIGHT = 1;
   static var BEHAVIOR_STATE_FOLLOW = 2;
   static var BEHAVIOR_STATE_AUTO = 3;
   static var BEHAVIOR_STATE_PULLED = 4;
   static var BEHAVIOR_STATE_IDLE = 5;
   static var BEHAVIOR_STATE_WATCH = 6;
   var ROTATE_RATE = 6;
   var MINIMUM_FOLLOW_DISTANCE = 175;
   var MIN_TURNING_VELOCITY = 0.25;
   var STATE_DELAY_TIME = 10;
   var COLLISION_SPEED = 1;
   var ACCELERATION = 0.75;
   var MAX_VELOCITY = 10;
   var MIN_VELOCITY = 0.2;
   var FRICTION = 0.9;
   var MIN_JUMP_SPEED = 5;
   var DEFAULT_AVOID_RANGE = 300;
   var FIGHT_AVOID_RANGE = 360;
   static var LEFT = 2;
   static var RIGHT = 3;
   static var FRONT = 0;
   static var REAR = 1;
   var mStateDelayTimer = 0;
   var mBehaviorState = 0;
   var mStateTimer = 0;
   var mAvoidTarget = null;
   var mState = horse.mapElement.Cow.prototype.STATE_IDLE;
   var mTotalVelocity = 0;
   var mAvoidRange = horse.mapElement.Cow.prototype.DEFAULT_AVOID_RANGE;
   var mAvoidAcceleration = 4;
   var mResistTime = 0;
   var mResistWait = 0;
   var mResisting = false;
   var mHoldingBack = false;
   var mHoldingBackVelocity = 0;
   var mScalePercent = 1;
   var mCanCorral = false;
   var mCanJump = false;
   var mCheckHits = true;
   function Cow(scope, position, asset, canCorral) /*: 7 6 4 5 3 */
   {
      super(scope, position, asset);
      this.mCanCorral = canCorral;
      this.mStateFrames = ["idle", "feed", "run", "walk", "struggle"];
      this.mCurrentCollisions = new Array(false, false, false, false);
      this.mScale = utils.Utils.getRandomNumber(60, 80, Math.floor);
      this.mRotation = utils.Utils.getRandomNumber(-180, 180);
      this.reset();
      mx.events.EventDispatcher.initialize(this);
   }
   function canBringIn()
   {
      return true;
   }
   function display(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc3_ = super.displayExternalAsset(scope);
      return _loc3_;
   }
   function getType()
   {
      return this.mAsset;
   }
   function setCanCorral(canCorral)
   {
      this.mCanCorral = canCorral;
   }
   function canCorral()
   {
      return this.mCanCorral;
   }
   function hide()
   {
      if(this.mBehaviorState == horse.mapElement.Cow.BEHAVIOR_STATE_IDLE || this.mBehaviorState == horse.mapElement.Cow.BEHAVIOR_STATE_AVOID)
      {
         this.mPosition = super.getPosition();
         this.mRotate = null;
         return super.hide();
      }
      else
      {
         return false;
      }
   }
   function setRotationRate(rate)
   {
      this.ROTATE_RATE = rate;
   }
   function setAcceleration(acc)
   {
      this.ACCELERATION = acc;
   }
   function setAvoidTarget(target)
   {
      this.mAvoidTarget = target;
   }
   function setAvoidTargetElement(target)
   {
      this.mAvoidTargetElement = target;
      this.mAvoidTarget = target.getClip();
   }
   function checkTerrainHits(terrain, fence) /*: 11 10 4 */
   {
      if(!this.mCheckHits && !fence)
      {
         return;
      }
      if(!fence || !this.mCheckHits)
      {
         this.localizeCollisionPoints();
         this.mCurrentCollisions = new Array(false, false, false, false);
      }
      var _loc2_ = false;
      var _loc3_ = this.mCollisionPoints[horse.mapElement.Cow.FRONT];
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + this.mMapContainer._x, _loc3_.y + this.mMapContainer._y))
      {
         if(this.mCanJump && fence && this.mVelocity >= this.MIN_JUMP_SPEED || !this.mCheckHits)
         {
            this.mState = this.STATE_JUMP;
            this.mContainer.jumping = true;
            this.mContainer.gotoAndStop("jump");
            caurina.transitions.Tweener.addTween(this.mContainer, {_xscale: 90, _yscale: 90, time: 0.25, transition: "linear"});
            caurina.transitions.Tweener.addTween(this.mContainer, {delay: 0.25, _xscale: this.mScale, _yscale: this.mScale, time: 0.25, transition: "linear"});
         }
         else
         {
            this.mTotalVelocity = -this.COLLISION_SPEED;
            this.mCurrentCollisions[horse.mapElement.Cow.FRONT] = true;
            _loc2_ = true;
         }
      }
      return _loc2_;
   }
   function update()
   {
      switch(this.mBehaviorState)
      {
         case horse.mapElement.Cow.BEHAVIOR_STATE_AVOID:
            this.avoidTarget();
            this.checkHits(this.mAvoidTargetElement);
            break;
         case horse.mapElement.Cow.BEHAVIOR_STATE_FIGHT:
            this.fight();
            this.checkHits(this.mAvoidTargetElement);
            break;
         case horse.mapElement.Cow.BEHAVIOR_STATE_FOLLOW:
            this.follow();
            this.checkHits(this.mAvoidTargetElement);
            break;
         case horse.mapElement.Cow.BEHAVIOR_STATE_AUTO:
            this.autoPilot();
            break;
         case horse.mapElement.Cow.BEHAVIOR_STATE_WATCH:
            this.mRotate.update();
            break;
         case horse.mapElement.Cow.BEHAVIOR_STATE_PULLED:
            this.checkHits(this.mAvoidTargetElement);
            if(this.mResisting)
            {
               this.mResistTime--;
               if(this.mResistTime < 0)
               {
                  this.mResisting = false;
                  this.mResistWait = utils.Utils.getRandomNumber(75, 150);
                  <horse.mapElement.Horse>(this.mAvoidTargetElement).letGo();
               }
            }
            else if(this.mResistWait < 0)
            {
               this.mHoldingBackVelocity = <horse.mapElement.Horse>(this.mAvoidTargetElement).holdBack(0.75);
               this.mResistTime = utils.Utils.getRandomNumber(15, 50, Math.floor);
               this.mResisting = true;
            }
            else
            {
               this.mResistWait--;
            }
            this.follow();
            break;
      }
      this.updateState();
   }
   function moveToTarget(target)
   {
      this.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_AUTO);
      this.mTarget = target;
      if(this.mRotate == null)
      {
         this.mRotate = new shared.MouseRotate(this.mScope, this.mContainer, this.ROTATE_RATE);
      }
      this.mRotate.setRotationTargetPosition(target);
   }
   function getLastGridPosition()
   {
      return this.mGridPosition;
   }
   function setBehaviorState(state)
   {
      if(state == horse.mapElement.Cow.BEHAVIOR_STATE_IDLE)
      {
         this.mTotalVelocity = 0;
      }
      else if(state == horse.mapElement.Cow.BEHAVIOR_STATE_AVOID)
      {
         this.mAvoidRange = this.DEFAULT_AVOID_RANGE;
         this.mAvoidAcceleration = 4;
         this.ROTATE_RATE = 3;
      }
      if(state != horse.mapElement.Cow.BEHAVIOR_STATE_FIGHT)
      {
         this.mResisting = false;
         this.mHoldingBack = false;
      }
      if(this.mBehaviorState == horse.mapElement.Cow.BEHAVIOR_STATE_PULLED)
      {
         <horse.mapElement.Horse>(this.mAvoidTargetElement).letGo();
      }
      if(state == horse.mapElement.Cow.BEHAVIOR_STATE_WATCH)
      {
         if(this.mRotate == null)
         {
            this.mRotate = new shared.MouseRotate(this.mScope, this.mContainer, this.ROTATE_RATE);
         }
         this.mRotate.setRotationTarget(this.mAvoidTarget);
      }
      this.mBehaviorState = state;
   }
   function setGridPosition(position)
   {
      this.mGridPosition = position;
   }
   function startFollow()
   {
      this.mBehaviorState = horse.mapElement.Cow.BEHAVIOR_STATE_FOLLOW;
      if(this.mRotate == null)
      {
         this.mRotate = new shared.MouseRotate(this.mScope, this.mContainer, this.ROTATE_RATE);
      }
      this.mRotate.setRotationTarget(this.mAvoidTarget);
   }
   function startPull()
   {
      this.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_PULLED);
      if(this.mRotate == null)
      {
         this.mRotate = new shared.MouseRotate(this.mScope, this.mContainer, this.ROTATE_RATE);
      }
      this.mRotate.setRotationTarget(this.mAvoidTarget);
   }
   function reset(position)
   {
      this.mTarget = null;
      this.mAvoidTarget = null;
      this.mAvoidTargetElement = null;
      this.mTotalVelocity = 0;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      if(position)
      {
         this.mContainer._x = position.x;
         this.mContainer._y = position.y;
         this.mContainer._rotation = 0;
      }
   }
   function getVelocityFactor()
   {
      var _loc3_ = Math.abs(this.mTotalVelocity);
      var _loc2_ = _loc3_ / this.MAX_VELOCITY;
      if(_loc2_ > 1)
      {
         _loc2_ = 1;
      }
      return _loc2_;
   }
   function follow()
   {
      var _loc3_ = new flash.geom.Point(this.mContainer._x, this.mContainer._y);
      var _loc5_ = new flash.geom.Point(this.mAvoidTarget._x, this.mAvoidTarget._y);
      var _loc4_ = flash.geom.Point.distance(_loc3_, _loc5_);
      var _loc2_ = true;
      if(this.mResisting)
      {
         if(this.mHoldingBack)
         {
            this.MAX_VELOCITY = 4;
         }
         else
         {
            this.MAX_VELOCITY = 4;
         }
      }
      else
      {
         this.MAX_VELOCITY = 10;
      }
      if(this.mResisting || this.mState == this.STATE_JUMP)
      {
         _loc2_ = false;
      }
      if(_loc4_ < this.MINIMUM_FOLLOW_DISTANCE)
      {
         this.move(false, _loc2_);
      }
      else
      {
         this.move(true, _loc2_);
      }
   }
   function move(accelerate, updateRotation)
   {
      if(updateRotation)
      {
         _loc3_ = this.getVelocityFactor();
         if(_loc3_ < 0.6)
         {
            _loc3_ = 0.6;
         }
         this.mRotate.setRotationRate(this.ROTATE_RATE * _loc3_);
         this.mRotate.update();
      }
      if(accelerate)
      {
         if(this.mTotalVelocity < this.MAX_VELOCITY)
         {
            this.mTotalVelocity += this.ACCELERATION;
         }
         else if(this.mTotalVelocity > this.MAX_VELOCITY)
         {
            this.mTotalVelocity -= this.ACCELERATION;
         }
      }
      else
      {
         this.mTotalVelocity *= this.FRICTION;
      }
      this.mTargetVelocity.x = Math.sin(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      var _loc4_ = Math.abs(this.mVelocity.x - this.mTargetVelocity.x);
      var _loc5_ = Math.abs(this.mVelocity.y - this.mTargetVelocity.y);
      var _loc2_ = this.ACCELERATION;
      if(_loc4_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.x > this.mTargetVelocity.x)
         {
            this.mVelocity.x -= _loc2_;
         }
         else if(this.mVelocity.x < this.mTargetVelocity.x)
         {
            this.mVelocity.x += _loc2_;
         }
      }
      if(_loc5_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.y > this.mTargetVelocity.y)
         {
            this.mVelocity.y -= _loc2_;
         }
         else if(this.mVelocity.y < this.mTargetVelocity.y)
         {
            this.mVelocity.y += _loc2_;
         }
      }
      if(this.checkCurrentCollision(horse.mapElement.Cow.FRONT) || this.checkCurrentCollision(horse.mapElement.Cow.REAR))
      {
         this.mVelocity.x = this.mTargetVelocity.x;
         this.mVelocity.y = this.mTargetVelocity.y;
      }
      if(Math.abs(this.mVelocity.x) > this.MIN_VELOCITY)
      {
         this.mContainer._x += this.mVelocity.x;
      }
      if(Math.abs(this.mVelocity.y) > this.MIN_VELOCITY)
      {
         this.mContainer._y += this.mVelocity.y;
      }
   }
   function checkCurrentCollision(point)
   {
      return this.mCurrentCollisions[point];
   }
   function setAvoidRange(range)
   {
      this.mAvoidRange = this.DEFAULT_AVOID_RANGE = range;
   }
   function setMapContainer(container)
   {
      this.mMapContainer = container;
   }
   function checkHits(target)
   {
      if(!this.mCheckHits)
      {
         return;
      }
      var _loc3_ = target.getClip();
      var _loc2_ = false;
      var _loc5_ = this.mCollisionPoints[horse.mapElement.Cow.FRONT];
      var _loc4_ = this.mCollisionPoints[horse.mapElement.Cow.REAR];
      if(CollisionDetection.pointHitTest(_loc3_, _loc5_.x + this.mMapContainer._x, _loc5_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = -this.COLLISION_SPEED;
         this.mCurrentCollisions[horse.mapElement.Cow.FRONT] = true;
         _loc2_ = true;
      }
      else if(CollisionDetection.pointHitTest(_loc3_, _loc4_.x + this.mMapContainer._x, _loc4_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = this.COLLISION_SPEED;
         this.mCurrentCollisions[horse.mapElement.Cow.REAR] = true;
         _loc2_ = true;
      }
      return _loc2_;
   }
   function setCanJump(canJump)
   {
      this.mCanJump = canJump;
   }
   function doCheckHits(check)
   {
      this.mCheckHits = check;
   }
   function setMaxVelocity(max)
   {
      this.MAX_VELOCITY = max;
   }
   function fight()
   {
      this.mAvoidRange = this.FIGHT_AVOID_RANGE;
      this.mAvoidAcceleration = 5;
      this.ROTATE_RATE = 6;
      this.avoidTarget();
   }
   function avoidTarget()
   {
      var _loc12_ = this.mAvoidRange;
      var _loc8_ = this.mAvoidAcceleration;
      var _loc9_ = 12;
      var _loc3_ = 0.94;
      var _loc6_ = undefined;
      var _loc11_ = 0;
      var _loc10_ = 0;
      var _loc7_ = undefined;
      this.mTotalVelocity = 0;
      var _loc5_ = this.mAvoidTarget._x - this.mContainer._x;
      var _loc4_ = this.mAvoidTarget._y - this.mContainer._y;
      _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
      if(_loc6_ < _loc12_)
      {
         if(!this.checkCurrentCollision(horse.mapElement.Cow.FRONT) && !this.checkCurrentCollision(horse.mapElement.Cow.REAR))
         {
            if(_loc8_ && _loc6_)
            {
               this.mTotalVelocity = Math.min(_loc9_, _loc8_ * _loc12_ / _loc6_);
            }
            else
            {
               this.mTotalVelocity = _loc9_;
            }
         }
         if(_loc3_)
         {
            this.mTotalVelocity *= _loc3_;
         }
         _loc7_ = Math.atan2(_loc4_, _loc5_);
         _loc13_ = Math.round(_loc7_ * 180 / 3.141592653589793);
         _loc2_ = this.mContainer._rotation - (_loc13_ - 90);
         if(_loc2_ < -180)
         {
            _loc2_ += 360;
         }
         else if(_loc2_ >= 180)
         {
            _loc2_ -= 360;
         }
         if(Math.abs(_loc2_) > 5)
         {
            if(_loc2_ > 0)
            {
               this.mContainer._rotation -= 5;
            }
            else
            {
               this.mContainer._rotation += 5;
            }
         }
         _loc11_ = Math.cos(_loc7_);
         _loc10_ = Math.sin(_loc7_);
      }
      else if(_loc3_)
      {
         this.mTotalVelocity *= _loc3_;
      }
      else
      {
         this.mTotalVelocity = 0;
      }
      if(this.mTotalVelocity)
      {
         this.mContainer._x -= _loc11_ * this.mTotalVelocity;
         this.mContainer._y -= _loc10_ * this.mTotalVelocity;
      }
   }
   function autoPilot()
   {
      var _loc2_ = this.mTarget.x - this.mContainer._x;
      var _loc3_ = this.mTarget.y - this.mContainer._y;
      var _loc4_ = 2;
      if(Math.abs(_loc2_) < this.MAX_VELOCITY && Math.abs(_loc3_) < this.MAX_VELOCITY)
      {
         this.reachedTarget();
      }
      else
      {
         this.move(true, true);
      }
   }
   function reachedTarget()
   {
      this.mTotalVelocity = 0;
      this.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
      this.mContainer._x = this.mTarget.x;
      this.mContainer._y = this.mTarget.y;
      this.mState = this.STATE_IDLE;
      this.mContainer.gotoAndStop(this.mStateFrames[this.STATE_IDLE]);
   }
   function updateState()
   {
      var _loc2_ = -1;
      if(this.mState == this.STATE_JUMP)
      {
         if(!this.mContainer.jumping)
         {
            _loc2_ = this.STATE_RUN;
         }
      }
      else if(this.mBehaviorState == horse.mapElement.Cow.BEHAVIOR_STATE_PULLED && this.mResisting)
      {
         _loc2_ = this.STATE_STRUGGLE;
      }
      else if(this.mBehaviorState == horse.mapElement.Cow.BEHAVIOR_STATE_FIGHT)
      {
         _loc2_ = this.STATE_RUN;
      }
      else
      {
         if(this.mBehaviorState == horse.mapElement.Cow.BEHAVIOR_STATE_IDLE)
         {
            this.mTotalVelocity = 0;
         }
         if(this.mStateDelayTimer == 0)
         {
            if(Math.abs(this.mTotalVelocity) > 5)
            {
               this.mStateDelayTimer = this.STATE_DELAY_TIME;
               _loc2_ = this.STATE_RUN;
            }
            else if(Math.abs(this.mTotalVelocity) > 1)
            {
               this.mStateDelayTimer = this.STATE_DELAY_TIME;
               _loc2_ = this.STATE_WALK;
            }
            else if(this.mState == this.STATE_WALK || this.mState == this.STATE_RUN || this.mStateTimer <= 0)
            {
               this.mStateTimer = utils.Utils.getRandomNumber(31, 100, Math.floor);
               _loc2_ = utils.Utils.pickRandomNumber([0, 1]);
            }
            else
            {
               this.mStateTimer--;
            }
         }
      }
      if(_loc2_ > 0 && _loc2_ != this.mState)
      {
         this.mState = _loc2_;
         this.mContainer.gotoAndStop(this.mStateFrames[this.mState]);
      }
      if(this.mStateDelayTimer > 0)
      {
         this.mStateDelayTimer--;
      }
   }
   function assetLoadComplete(clip)
   {
      super.assetLoadComplete();
      this.mScalePercent = this.mScale / 100;
   }
   function localizeCollisionPoints()
   {
      this.mCollisionPoints = new Array();
      this.mCollisionPoints[horse.mapElement.Cow.FRONT] = new flash.geom.Point(0, -45 * this.mScalePercent);
      this.mCollisionPoints[horse.mapElement.Cow.REAR] = new flash.geom.Point(0, 70 * this.mScalePercent);
      for(var _loc2_ = 0; _loc2_ < this.mCollisionPoints.length; _loc2_++)
      {
         this.mContainer.localToGlobal(this.mCollisionPoints[_loc2_]);
         this.mCollisionPoints[_loc2_].x -= this.mMapContainer._x + com.poptropica.models.PopModelConst.__get__gameplayX();
         this.mCollisionPoints[_loc2_].y -= this.mMapContainer._y + com.poptropica.models.PopModelConst.__get__gameplayY();
      }
   }
}
