class horse.mapElement.Horse extends shared.mapElement.MapElement
{
   var mTotalVelocity = 0;
   var mAutoPilot = false;
   var mFrameMotion = 0;
   var mSplashing = false;
   var mInitFrameRotation = 0;
   var mAccelerate = false;
   var mHoldBack = false;
   var mMaxVelocityStage = 0;
   var mBoostCounter = 0;
   var mHoldBackFactor = 1;
   var mGraphicsUpdate = 0;
   var mState = 0;
   var mTurning = false;
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   static var LEFT_FRONT = 4;
   static var RIGHT_FRONT = 5;
   static var LEFT_REAR = 6;
   static var RIGHT_REAR = 7;
   static var LASSO_POINT = 8;
   static var STATE_NULL = 0;
   static var STATE_IDLE = 1;
   static var STATE_WALK = 2;
   static var STATE_RUN = 3;
   static var STATE_JUMP = 4;
   static var STATE_TURNING = 5;
   var mCurrentMaxVelocity = 3;
   var MAX_VELOCITY = 12;
   var MAX_REVERSE_VELOCITY = -2;
   var MIN_VELOCITY = 0.5;
   var ROTATE_RATE = 6;
   var FRICTION = 0.94;
   var BRAKE_FRICTION = 0.5;
   var ACCELERATION = 0.75;
   var TURNING_ACCELERATION = 0.75;
   var REVERSE_ACCELERATION = 0.5;
   var MIN_TURNING_VELOCITY = 0.25;
   var COLLISION_DECELERATION = 0.9;
   var COLLISION_SPEED = 1;
   var GRAPHICS_UPDATE_RATE_WALK = 0.25;
   var GRAPHICS_UPDATE_RATE_RUN = 0.4;
   var DUST_RATE = 600;
   var MIN_DUST_SPEED = 2;
   var CONTAINER_SCALE = 70;
   var MIN_JUMP_SPEED = 7;
   var STATE_DELAY_TIME = 25;
   var mStateDelayTimer = 0;
   function Horse(scope, position, asset)
   {
      super(scope, position, asset);
      mx.events.EventDispatcher.initialize(this);
      this.mStatic = false;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      this.mCurrentCollisions = new Array(false, false, false, false);
      this.mScale = this.CONTAINER_SCALE;
      this.display(scope);
      this.mEffectsClip = this.mScope.createEmptyMovieClip("fx", this.mScope.getNextHighestDepth());
      this.startDust(this.DUST_RATE);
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
   function letGo()
   {
      if(this.mHoldBack)
      {
         this.resetMaxVelocity();
      }
   }
   function holdBack(factor)
   {
      if(!this.mHoldBack)
      {
         this.mCurrentMaxVelocity *= factor;
         this.mHoldBackFactor = factor;
         this.mHoldBack = true;
      }
      return this.mCurrentMaxVelocity;
   }
   function resetPlayer()
   {
      this.mContainer.player._xscale = this.mContainer.player._yscale = this.mInitRiderScale;
      this.mContainer.player.hat._yscale = 100;
      this.mContainer.player._x = this.mContainer.player._y = 0;
      this.mContainer.reins._yscale = 100;
   }
   function reset(position)
   {
      this.resetMaxVelocity();
      this.mState = horse.mapElement.Horse.STATE_NULL;
      this.mAccelerate = false;
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTargetMapElement = null;
      this.mFrameMotion = 0;
      this.mTotalVelocity = 0;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      this.resetPlayer();
      if(position)
      {
         this.mContainer._x = position.x;
         this.mContainer._y = position.y;
         this.mContainer._rotation = 0;
      }
      this.mContainer.gotoAndStop("idle");
      this.mTurning = false;
   }
   function moveToTarget(target, sceneData) /*: 4 3 2 */
   {
      this.mAutoPilot = true;
      this.mTarget = target;
      if(sceneData)
      {
         this.mTargetSceneData = sceneData;
      }
      this.mMouseRotate.setRotationTargetPosition(target);
   }
   function update(lock)
   {
      var _loc12_ = Math.abs(this.mTotalVelocity);
      var _loc2_ = this.getMaxVelocityFactor();
      var _loc3_ = _loc2_;
      var _loc6_ = this.mMouseRotate.getTurnDirection();
      if(_loc2_ < 0.5)
      {
         _loc2_ = 0.5;
      }
      if(this.checkCurrentCollision(horse.mapElement.Horse.LEFT))
      {
         this.mContainer._rotation += this.ROTATE_RATE * _loc2_;
      }
      else if(this.checkCurrentCollision(horse.mapElement.Horse.RIGHT))
      {
         this.mContainer._rotation -= this.ROTATE_RATE * _loc2_;
      }
      else if(this.mState != horse.mapElement.Horse.STATE_JUMP && !lock)
      {
         this.mMouseRotate.setRotationRate(this.ROTATE_RATE * _loc2_);
         _loc11_ = this.mMouseRotate.update();
         if(Math.abs(_loc11_) > 5)
         {
            if(this.mState == horse.mapElement.Horse.STATE_IDLE)
            {
               this.mTurning = true;
            }
         }
         else
         {
            this.mTurning = false;
         }
      }
      else
      {
         _loc6_ = 0;
      }
      var _loc7_ = _loc3_ * 2;
      var _loc9_ = 25;
      if(_loc6_ < 0 && _loc3_ > 0.35)
      {
         if(this.mFrameMotion < _loc9_ * _loc3_)
         {
            this.mFrameMotion += _loc7_;
         }
      }
      else if(_loc6_ > 0 && _loc3_ > 0.35)
      {
         if(this.mFrameMotion > -_loc9_ * _loc3_)
         {
            this.mFrameMotion -= _loc7_;
         }
      }
      else if(this.mFrameMotion != 0)
      {
         _loc5_ = 3;
         if(this.mFrameMotion > _loc5_)
         {
            this.mFrameMotion -= _loc5_;
         }
         else if(this.mFrameMotion < -_loc5_)
         {
            this.mFrameMotion += _loc5_;
         }
         else
         {
            this.mFrameMotion = 0;
         }
      }
      this.mTargetVelocity.x = Math.sin(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      var _loc8_ = Math.abs(this.mVelocity.x - this.mTargetVelocity.x);
      var _loc10_ = Math.abs(this.mVelocity.y - this.mTargetVelocity.y);
      var _loc4_ = this.ACCELERATION;
      if(_loc8_ > 5 || _loc10_ > 5)
      {
         _loc4_ = this.TURNING_ACCELERATION;
      }
      if(_loc8_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.x > this.mTargetVelocity.x)
         {
            this.mVelocity.x -= _loc4_;
         }
         else if(this.mVelocity.x < this.mTargetVelocity.x)
         {
            this.mVelocity.x += _loc4_;
         }
      }
      if(_loc10_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.y > this.mTargetVelocity.y)
         {
            this.mVelocity.y -= _loc4_;
         }
         else if(this.mVelocity.y < this.mTargetVelocity.y)
         {
            this.mVelocity.y += _loc4_;
         }
      }
      if(this.checkCurrentCollision(horse.mapElement.Horse.FRONT) || this.checkCurrentCollision(horse.mapElement.Horse.REAR))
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
      this.updateGraphics();
      if(this.mAutoPilot)
      {
         if(flash.geom.Point.distance(this.mTarget, this.getPosition()) < 50)
         {
            this.reachedTarget();
         }
      }
   }
   function getMaxVelocity()
   {
      return this.mCurrentMaxVelocity;
   }
   function getVelocity()
   {
      return this.mVelocity;
   }
   function getVelocityFactor()
   {
      var _loc3_ = Math.abs(this.mTotalVelocity);
      var _loc2_ = _loc3_ / this.mCurrentMaxVelocity;
      if(_loc2_ > 1)
      {
         _loc2_ = 1;
      }
      return _loc2_;
   }
   function getMaxVelocityFactor()
   {
      var _loc3_ = Math.abs(this.mTotalVelocity);
      var _loc2_ = _loc3_ / this.MAX_VELOCITY;
      if(_loc2_ > 1)
      {
         _loc2_ = 1;
      }
      return _loc2_;
   }
   function reachedTarget() /*: 5 */
   {
      this.dispatchEvent({type: "ReachedTarget", position: this.mTarget, scene: this.mTargetSceneData});
      this.endAutoPilot();
   }
   function initGraphics()
   {
      this.mFrameMotion = 0;
      this.mInitFrameRotation = this.mContainer.steering._rotation;
      this.mInitRiderScale = 100;
      this.mContainer.colorFilters1._visible = this.mContainer.colorFilters2._visible = this.mContainer.colorFilters3._visible = this.mContainer.colorFilters4._visible = false;
   }
   function updateGraphics()
   {
      var _loc2_ = undefined;
      if(this.mState != horse.mapElement.Horse.STATE_JUMP)
      {
         if(this.mTotalVelocity > 7 || this.mHoldBack && this.mTotalVelocity > 4)
         {
            if(this.mState != horse.mapElement.Horse.STATE_RUN && this.mStateDelayTimer == 0)
            {
               this.resetPlayer();
               this.snapReins();
               this.mStateDelayTimer = this.STATE_DELAY_TIME;
               this.mState = horse.mapElement.Horse.STATE_RUN;
               this.mContainer.gotoAndStop("run");
               this.mGraphicsUpdate = 0;
            }
            this.mGraphicsUpdate += this.GRAPHICS_UPDATE_RATE_RUN;
            _loc2_ = Math.sin(this.mGraphicsUpdate);
            this.mContainer.player._y = _loc2_ * 2;
            this.mContainer.player.hat._y = _loc2_ * 4;
            this.mContainer.player._xscale = this.mContainer.player._yscale = this.mInitRiderScale + _loc2_ * 2;
            this.mContainer.player.hat._yscale = this.mInitRiderScale + _loc2_ * 4;
            this.mContainer.reins._yscale = this.mInitRiderScale + _loc2_ * 22;
         }
         else if(Math.abs(this.mTotalVelocity) >= 0.5 && Math.abs(this.mTotalVelocity) < 6 || this.mTurning)
         {
            if(this.mState != horse.mapElement.Horse.STATE_WALK && this.mStateDelayTimer == 0)
            {
               this.resetPlayer();
               this.mStateDelayTimer = this.STATE_DELAY_TIME;
               this.mState = horse.mapElement.Horse.STATE_WALK;
               this.mContainer.gotoAndStop("walk");
               this.mGraphicsUpdate = 0;
            }
            this.mGraphicsUpdate += this.GRAPHICS_UPDATE_RATE_WALK;
            _loc2_ = Math.sin(this.mGraphicsUpdate);
            this.mContainer.player._y = _loc2_;
            this.mContainer.player.hat._y = _loc2_ * 2;
            this.mContainer.player._xscale = this.mContainer.player._yscale = this.mInitRiderScale + _loc2_;
            this.mContainer.player.hat._yscale = this.mInitRiderScale + _loc2_ * 2;
            this.mContainer.reins._yscale = this.mInitRiderScale + _loc2_ * 20;
         }
         else if(Math.abs(this.mTotalVelocity) < 0.5)
         {
            if(this.mState != horse.mapElement.Horse.STATE_IDLE)
            {
               this.resetPlayer();
               this.mState = horse.mapElement.Horse.STATE_IDLE;
               this.mContainer.gotoAndStop("idle");
               this.mGraphicsUpdate = 0;
            }
         }
      }
      else if(!this.mContainer.jumping)
      {
         this.mState = horse.mapElement.Horse.STATE_NULL;
      }
      if(this.mStateDelayTimer > 0)
      {
         this.mStateDelayTimer--;
      }
   }
   function endAutoPilot()
   {
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTargetMapElement = null;
      this.mMouseRotate.setRotationTargetPosition(null);
   }
   function getAngleDelta()
   {
      return this.mMouseRotate.getAngleDelta();
   }
   function accelerate()
   {
      this.mAccelerate = true;
      var _loc2_ = this.mCurrentMaxVelocity;
      if(this.mHoldBack)
      {
         _loc2_ = this.mCurrentMaxVelocity * this.mHoldBackFactor;
      }
      if(this.mTotalVelocity < _loc2_)
      {
         if(this.mTotalVelocity == 0)
         {
            this.snapReins();
         }
         this.mTotalVelocity += this.ACCELERATION;
         this.peelOut();
      }
      else if(this.mTotalVelocity > _loc2_)
      {
         this.mTotalVelocity -= this.ACCELERATION;
         this.peelOut();
      }
      if(this.mHoldBack && this.mTotalVelocity > 4)
      {
         _loc4_ = this.mCollisionPoints[horse.mapElement.Horse.LEFT_REAR];
         _loc3_ = this.mCollisionPoints[horse.mapElement.Horse.RIGHT_REAR];
         if(Math.random() > 0.5)
         {
            this.createDirt(_loc3_.x, _loc3_.y);
         }
         else
         {
            this.createDirt(_loc4_.x, _loc4_.y);
         }
      }
   }
   function peelOut()
   {
      if(this.getVelocityFactor() < 0.75 && !this.mSplashing && !this.mHoldBack)
      {
         _loc2_ = this.mCollisionPoints[horse.mapElement.Horse.LEFT_FRONT];
         _loc3_ = this.mCollisionPoints[horse.mapElement.Horse.RIGHT_FRONT];
         _loc5_ = this.mCollisionPoints[horse.mapElement.Horse.LEFT_REAR];
         _loc4_ = this.mCollisionPoints[horse.mapElement.Horse.RIGHT_REAR];
         if(Math.random() > 0.5)
         {
            this.createDirt(_loc2_.x, _loc2_.y);
            this.createDirt(_loc4_.x, _loc4_.y);
         }
         else
         {
            this.createDirt(_loc3_.x, _loc3_.y);
            this.createDirt(_loc5_.x, _loc5_.y);
         }
      }
   }
   function reverse()
   {
      this.mAccelerate = true;
      this.resetMaxVelocity();
      if(this.mTotalVelocity > this.MAX_REVERSE_VELOCITY)
      {
         this.mTotalVelocity -= this.REVERSE_ACCELERATION;
         this.peelOut();
      }
   }
   function applyFriction(friction)
   {
      this.mAccelerate = false;
      if(friction == undefined)
      {
         friction = this.FRICTION;
      }
      if(Math.abs(this.mTotalVelocity) < this.MIN_VELOCITY)
      {
         this.mTotalVelocity = 0;
      }
      else
      {
         this.mTotalVelocity *= friction;
      }
   }
   function brake()
   {
      this.applyFriction(this.BRAKE_FRICTION);
   }
   function checkCurrentCollision(point)
   {
      return this.mCurrentCollisions[point];
   }
   function checkTerrainHits(terrain, fence)
   {
      if(!fence)
      {
         this.localizeCollisionPoints();
         this.mCurrentCollisions = new Array(false, false, false, false);
      }
      var _loc2_ = false;
      var _loc3_ = this.mCollisionPoints[horse.mapElement.Horse.LEFT];
      var _loc4_ = this.mCollisionPoints[horse.mapElement.Horse.RIGHT];
      var _loc6_ = this.mCollisionPoints[horse.mapElement.Horse.FRONT];
      var _loc5_ = this.mCollisionPoints[horse.mapElement.Horse.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + this.mMapContainer._x, _loc3_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[horse.mapElement.Horse.LEFT] = true;
         this.createDirt(_loc3_.x, _loc3_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x + this.mMapContainer._x, _loc4_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[horse.mapElement.Horse.RIGHT] = true;
         this.createDirt(_loc4_.x, _loc4_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc6_.x + this.mMapContainer._x, _loc6_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = -this.COLLISION_SPEED;
         this.mCurrentCollisions[horse.mapElement.Horse.FRONT] = true;
         _loc2_ = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x + this.mMapContainer._x, _loc5_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = this.COLLISION_SPEED;
         this.mCurrentCollisions[horse.mapElement.Horse.REAR] = true;
         _loc2_ = true;
      }
      if(this.mAutoPilot && (this.mCurrentCollisions[horse.mapElement.Horse.FRONT] || this.mCurrentCollisions[horse.mapElement.Horse.REAR]))
      {
         this.reachedTarget();
      }
      if(_loc2_)
      {
         this.resetMaxVelocity();
      }
      return _loc2_;
   }
   function checkFenceHits(terrain) /*: 9 7 */
   {
      if(this.mState != horse.mapElement.Horse.STATE_JUMP)
      {
         if(this.mTotalVelocity < this.MIN_JUMP_SPEED)
         {
            return this.checkTerrainHits(terrain, true);
         }
         else
         {
            _loc2_ = this.mCollisionPoints[horse.mapElement.Horse.FRONT];
            if(CollisionDetection.pointHitTest(terrain, _loc2_.x + this.mMapContainer._x, _loc2_.y + this.mMapContainer._y))
            {
               this.mState = horse.mapElement.Horse.STATE_JUMP;
               this.mContainer.jumping = true;
               this.mContainer.gotoAndStop("jump");
               caurina.transitions.Tweener.addTween(this.mContainer, {_xscale: 90, _yscale: 90, time: 0.25, transition: "linear"});
               caurina.transitions.Tweener.addTween(this.mContainer, {delay: 0.25, _xscale: this.CONTAINER_SCALE, _yscale: this.CONTAINER_SCALE, time: 0.25, transition: "linear"});
            }
         }
      }
      return false;
   }
   function setMaxVelocityFactor(factor)
   {
      var _loc2_ = factor * this.MAX_VELOCITY;
      if(_loc2_ > 2.5)
      {
         this.mCurrentMaxVelocity = _loc2_;
      }
      else
      {
         this.mCurrentMaxVelocity = 0;
      }
   }
   function resetMaxVelocity()
   {
      this.mHoldBack = false;
      this.mBoostCounter = 0;
      this.mMaxVelocityStage = 0;
   }
   function snapReins()
   {
      this.mContainer.reins.leftRein.play();
      this.mContainer.reins.rightRein.play();
   }
   function reduceSpeedBoost()
   {
      if(this.mMaxVelocityStage > 0)
      {
         if(this.mBoostCounter == this.mBoostTimes[this.mMaxVelocityStage])
         {
            this.mMaxVelocityStage--;
            this.mBoostCounter = 0;
         }
         else
         {
            this.mBoostCounter++;
         }
      }
   }
   function checkWaterHits(terrain)
   {
      if(this.mState == horse.mapElement.Horse.STATE_JUMP)
      {
         return;
      }
      this.mSplashing = false;
      var _loc2_ = false;
      var _loc3_ = this.mCollisionPoints[horse.mapElement.Horse.FRONT];
      var _loc4_ = this.mCollisionPoints[horse.mapElement.Horse.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + this.mMapContainer._x, _loc3_.y + this.mMapContainer._y))
      {
         _loc2_ = true;
         this.createSplash(_loc3_.x, _loc3_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x + this.mMapContainer._x, _loc4_.y + this.mMapContainer._y))
      {
         _loc2_ = true;
         this.createSplash(_loc4_.x, _loc4_.y);
      }
      if(_loc2_ && this.mTotalVelocity > 8)
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
      }
      if(_loc2_)
      {
         this.mSplashing = true;
      }
      return this.mSplashing;
   }
   function setMapContainer(container)
   {
      this.mMapContainer = container;
   }
   function getLassoAnchor()
   {
      return this.mCollisionPoints[horse.mapElement.Horse.LASSO_POINT];
   }
   function createDirt(x, y) /*: 18 16 15 */
   {
      if(Math.abs(this.mVelocity.x) < 0.4 && Math.abs(this.mVelocity.y) < 0.4)
      {
         return;
      }
      var _loc6_ = utils.Utils.getRandomNumber(x - 5, x + 5);
      var _loc5_ = utils.Utils.getRandomNumber(y - 5, y + 5);
      var _loc3_ = utils.Utils.getRandomNumber(60, 120);
      var _loc2_ = this.mEffectsClip.getNextHighestDepth();
      var _loc4_ = this.mEffectsClip.attachMovie("dirt", "dirt" + _loc2_, _loc2_, {_x: _loc6_, _y: _loc5_, _xscale: _loc3_, _yscale: _loc3_});
      caurina.transitions.Tweener.addTween(_loc4_, {_xscale: 0, _yscale: 0, _rotation: 180, time: 0.6, transition: "linear", onComplete: Delegate.create(this, this.removeClip), onCompleteParams: [_loc4_]});
   }
   function createSplash(x, y, minScale, maxScale, splashSpeed) /*: 11 10 9 7 6 3 */
   {
      if(Math.abs(this.mTotalVelocity) < 1)
      {
         return;
      }
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      var _loc8_ = 4;
      if(minScale == undefined)
      {
         minScale = 60 * this.getVelocityFactor();
      }
      if(maxScale == undefined)
      {
         maxScale = 95 * this.getVelocityFactor();
      }
      if(splashSpeed == undefined)
      {
         splashSpeed = 8 * this.getVelocityFactor();
      }
      for(var _loc4_ = 0; _loc4_ <= _loc8_; _loc4_++)
      {
         _loc5_ = this.mEffectsClip.getNextHighestDepth();
         _loc2_ = this.mEffectsClip.attachMovie("splashDrop", "drop" + _loc5_, _loc5_);
         _loc2_._x = x + Math.random() * 20 - 10;
         _loc2_._y = y + Math.random() * 20 - 10;
         _loc2_.vx = Math.random() * splashSpeed - splashSpeed * 0.5;
         _loc2_.vy = Math.random() * splashSpeed - splashSpeed * 0.5;
         _loc2_._xscale = _loc2_._yscale = utils.Utils.getRandomNumber(minScale, maxScale);
         _loc2_._rotation = Math.random() * 360;
         _loc2_.onEnterFrame = Delegate.create(this, this.moveDrop, _loc2_);
      }
   }
   function moveDrop(clip)
   {
      clip._x += clip.vx;
      clip._y += clip.vy;
      clip.vx *= 0.9;
      clip.vy *= 0.9;
      clip._alpha -= 5;
      clip._xscale -= 5;
      clip._yscale -= 5;
      if(clip._alpha < 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function createDust()
   {
      var _loc2_ = this.mCollisionPoints[horse.mapElement.Horse.REAR];
      if(this.mTotalVelocity < 0)
      {
         _loc2_ = this.mCollisionPoints[horse.mapElement.Horse.FRONT];
      }
      var _loc5_ = _loc2_.x - 25;
      var _loc3_ = _loc2_.x + 25;
      var _loc6_ = _loc2_.y - 25;
      var _loc4_ = _loc2_.y + 25;
      this.addDustCloud(_loc5_, _loc3_, _loc6_, _loc4_);
   }
   function stopDust()
   {
      _global.clearInterval(this.mDustInt);
   }
   function startDust(rate)
   {
      this.mDustInt = _global.setTimeout(Delegate.create(this, this.createDust), rate);
   }
   function addDustCloud(xMin, xMax, yMin, yMax) /*: 24 22 20 23 21 */
   {
      var _loc7_ = this.DUST_RATE;
      if(this.mTotalVelocity > this.MIN_DUST_SPEED && !this.mSplashing)
      {
         _loc9_ = utils.Utils.getRandomNumber(xMin, xMax);
         _loc8_ = utils.Utils.getRandomNumber(yMin, yMax);
         _loc6_ = this.mEffectsClip.getNextHighestDepth();
         _loc3_ = this.getMaxVelocityFactor();
         _loc5_ = utils.Utils.getRandomNumber(15, 80) * _loc3_;
         _loc4_ = utils.Utils.getRandomNumber(100, 200) * _loc3_;
         _loc2_ = this.mEffectsClip.attachMovie("dust", "dust" + _loc6_, _loc6_, {_x: _loc9_, _y: _loc8_, _xscale: _loc5_, _yscale: _loc5_});
         _loc2_._alpha = 80;
         caurina.transitions.Tweener.addTween(_loc2_, {_alpha: 0, _xscale: _loc4_, _yscale: _loc4_, _rotation: 100, time: 0.65, transition: "easeOutSine", onComplete: Delegate.create(this, this.removeClip), onCompleteParams: [_loc2_]});
         _loc7_ = this.DUST_RATE / this.mTotalVelocity;
      }
      this.startDust(_loc7_);
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function localizeCollisionPoints()
   {
      this.mCollisionPoints = new Array();
      this.mCollisionPoints[horse.mapElement.Horse.LEFT] = new flash.geom.Point(-25, 0);
      this.mCollisionPoints[horse.mapElement.Horse.RIGHT] = new flash.geom.Point(25, 0);
      this.mCollisionPoints[horse.mapElement.Horse.FRONT] = new flash.geom.Point(0, -75);
      this.mCollisionPoints[horse.mapElement.Horse.REAR] = new flash.geom.Point(0, 50);
      this.mCollisionPoints[horse.mapElement.Horse.LEFT_FRONT] = new flash.geom.Point(-25, -10);
      this.mCollisionPoints[horse.mapElement.Horse.RIGHT_FRONT] = new flash.geom.Point(25, -10);
      this.mCollisionPoints[horse.mapElement.Horse.LEFT_REAR] = new flash.geom.Point(-25, 40);
      this.mCollisionPoints[horse.mapElement.Horse.RIGHT_REAR] = new flash.geom.Point(25, 40);
      this.mCollisionPoints[horse.mapElement.Horse.LASSO_POINT] = new flash.geom.Point(5, this.mContainer.player._y - 20);
      for(var _loc2_ = 0; _loc2_ < this.mCollisionPoints.length; _loc2_++)
      {
         this.mContainer.localToGlobal(this.mCollisionPoints[_loc2_]);
         this.mCollisionPoints[_loc2_].x -= this.mMapContainer._x + com.poptropica.models.PopModelConst.__get__gameplayX();
         this.mCollisionPoints[_loc2_].y -= this.mMapContainer._y + com.poptropica.models.PopModelConst.__get__gameplayY();
      }
   }
   function assetLoadComplete(clip)
   {
      super.assetLoadComplete(clip);
      this.initGraphics();
      this.mMouseRotate = new shared.MouseRotate(this.mScope, this.mContainer, this.ROTATE_RATE);
   }
}
