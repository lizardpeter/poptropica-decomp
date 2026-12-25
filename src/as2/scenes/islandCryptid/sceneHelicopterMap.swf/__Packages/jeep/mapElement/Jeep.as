class jeep.mapElement.Jeep extends shared.mapElement.MapElement
{
   var mTotalVelocity = 0;
   var mAutoPilot = false;
   var mBumpImpact = 0;
   var mSplashing = false;
   var mBumpRecover = 0;
   var mAccelerate = false;
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   static var LEFT_FRONT = 4;
   static var RIGHT_FRONT = 5;
   static var LEFT_REAR = 6;
   static var RIGHT_REAR = 7;
   var MAX_VELOCITY = 15;
   var MAX_REVERSE_VELOCITY = -7;
   var MIN_VELOCITY = 0.2;
   var ROTATE_RATE = jeep.mapElement.Jeep.prototype.MAX_VELOCITY * 0.2;
   var FRICTION = 0.94;
   var BRAKE_FRICTION = 0.5;
   var ACCELERATION = 0.2;
   var TURNING_ACCELERATION = 0.5;
   var REVERSE_ACCELERATION = 0.5;
   var MIN_TURNING_VELOCITY = 1.5;
   var COLLISION_DECELERATION = 0.85;
   var COLLISION_SPEED = 1;
   var GRAPHICS_UPDATE_RATE = 0.3;
   var DUST_RATE = 0.5;
   var MIN_DUST_SPEED = 2;
   function Jeep(scope, position, asset)
   {
      super(scope, position, asset);
      mx.events.EventDispatcher.initialize(this);
      this.mStatic = false;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      this.mCurrentCollisions = new Array(false, false, false, false);
      this.display(scope);
      this.mEffectsClip = this.mScope.createEmptyMovieClip("fx", this.mScope.getNextHighestDepth());
      this.mTimer = new FrameTimer(this.mEffectsClip);
      this.startDust(this.DUST_RATE);
   }
   function display(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc3_ = super.display(scope);
      this.initGraphics();
      this.mMouseRotate = new shared.MouseRotate(this.mScope, _loc3_, this.ROTATE_RATE);
      return _loc3_;
   }
   function resetPlayer(position)
   {
      this.mAccelerate = false;
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTargetMapElement = null;
      this.mFrameMotion = new flash.geom.Point(0, 0);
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
   function moveToTarget(target, mapElement)
   {
      this.mAutoPilot = true;
      this.mTarget = target;
      if(mapElement)
      {
         this.mTargetMapElement = mapElement;
      }
      this.mMouseRotate.setRotationTargetPosition(target);
   }
   function update()
   {
      var _loc10_ = Math.abs(this.mTotalVelocity);
      var _loc2_ = this.getVelocityFactor();
      var _loc4_ = _loc2_;
      var _loc6_ = this.mMouseRotate.getTurnDirection();
      if(_loc2_ < 0.7)
      {
         _loc2_ = 0.7;
      }
      if(this.checkCurrentCollision(jeep.mapElement.Jeep.LEFT))
      {
         this.mContainer._rotation += this.ROTATE_RATE * 0.75 * _loc2_;
      }
      else if(this.checkCurrentCollision(jeep.mapElement.Jeep.RIGHT))
      {
         this.mContainer._rotation -= this.ROTATE_RATE * 0.75 * _loc2_;
      }
      else if(_loc10_ > this.MIN_TURNING_VELOCITY && this.mAccelerate)
      {
         if(this.mTotalVelocity > 0)
         {
            this.mMouseRotate.setRotationRate(this.ROTATE_RATE * _loc2_);
         }
         else
         {
            this.mMouseRotate.setRotationRate(-this.ROTATE_RATE * _loc2_);
         }
         this.mMouseRotate.update();
      }
      else
      {
         _loc6_ = 0;
      }
      var _loc7_ = 0.1 * _loc4_;
      if(_loc6_ < 0 && _loc4_ > 0.35)
      {
         if(this.mFrameMotion.x < _loc4_)
         {
            this.mFrameMotion.x += _loc7_;
         }
      }
      else if(_loc6_ > 0 && _loc4_ > 0.35)
      {
         if(this.mFrameMotion.x > -_loc4_)
         {
            this.mFrameMotion.x -= _loc7_;
         }
      }
      else if(this.mFrameMotion.x != 0)
      {
         _loc3_ = _loc7_;
         if(_loc3_ < 0.04)
         {
            _loc3_ = 0.06;
         }
         if(this.mFrameMotion.x > _loc3_)
         {
            this.mFrameMotion.x -= _loc3_;
         }
         else if(this.mFrameMotion.x < -_loc3_)
         {
            this.mFrameMotion.x += _loc3_;
         }
         else
         {
            this.mFrameMotion.x = 0;
         }
      }
      this.mTargetVelocity.x = Math.sin(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      var _loc8_ = Math.abs(this.mVelocity.x - this.mTargetVelocity.x);
      var _loc9_ = Math.abs(this.mVelocity.y - this.mTargetVelocity.y);
      var _loc5_ = this.ACCELERATION;
      if(_loc8_ > 5 || _loc9_ > 5)
      {
         _loc5_ = this.TURNING_ACCELERATION;
      }
      if(_loc8_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.x > this.mTargetVelocity.x)
         {
            this.mVelocity.x -= _loc5_;
         }
         else if(this.mVelocity.x < this.mTargetVelocity.x)
         {
            this.mVelocity.x += _loc5_;
         }
      }
      if(_loc9_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.y > this.mTargetVelocity.y)
         {
            this.mVelocity.y -= _loc5_;
         }
         else if(this.mVelocity.y < this.mTargetVelocity.y)
         {
            this.mVelocity.y += _loc5_;
         }
      }
      if(this.checkCurrentCollision(jeep.mapElement.Jeep.FRONT) || this.checkCurrentCollision(jeep.mapElement.Jeep.REAR))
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
   function getVelocityFactor()
   {
      var _loc2_ = Math.abs(this.mTotalVelocity);
      if(this.MAX_VELOCITY != 0)
      {
         return _loc2_ / this.MAX_VELOCITY;
      }
      else
      {
         return 0;
      }
   }
   function reachedTarget() /*: 5 */
   {
      this.dispatchEvent({type: "ReachedTarget", position: this.mTarget, scene: <shared.mapElement.Location>(this.mTargetMapElement).getScene()});
      this.endAutoPilot();
   }
   function initGraphics()
   {
      this.mMagnitude = new flash.geom.Point(12, 0);
      this.mFrameMotion = new flash.geom.Point(0, 0);
      this.mContainer.chasis.by = this.mContainer.chasis._y;
      this.mContainer.hull.by = this.mContainer.hull._y;
      this.mContainer.top.by = this.mContainer.top._y;
      this.mContainer.roof.by = this.mContainer.roof._y;
   }
   function updateGraphics()
   {
      if(this.mBumpImpact > 0)
      {
         this.mBumpRecover = 12;
         this.mMagnitude.y = this.getVelocityFactor() * 10;
         this.mBumpImpact -= 1;
      }
      else if(this.mBumpRecover > 3)
      {
         this.mMagnitude.y = this.getVelocityFactor() * this.mBumpRecover;
         this.mBumpRecover -= 1;
      }
      else
      {
         this.mMagnitude.y = this.getVelocityFactor() * 3;
      }
      this.mFrameMotion.y += this.GRAPHICS_UPDATE_RATE;
      this.mContainer.chasis._y = this.mContainer.chasis.by - this.mMagnitude.y / 8 * Math.sin(this.mFrameMotion.y);
      this.mContainer.hull._y = this.mContainer.hull.by + this.mMagnitude.y / 8 * Math.sin(this.mFrameMotion.y);
      this.mContainer.top._y = this.mContainer.top.by + this.mMagnitude.y / 2 * Math.sin(this.mFrameMotion.y);
      this.mContainer.roof._y = this.mContainer.roof.by + this.mMagnitude.y * Math.sin(this.mFrameMotion.y);
      this.mContainer.chasis._x = (0 - this.mMagnitude.x / 8) * Math.sin(this.mFrameMotion.x);
      this.mContainer.hull._x = this.mMagnitude.x / 8 * Math.sin(this.mFrameMotion.x);
      this.mContainer.top._x = this.mMagnitude.x / 2 * Math.sin(this.mFrameMotion.x);
      this.mContainer.roof._x = this.mMagnitude.x * Math.sin(this.mFrameMotion.x);
      this.mContainer.top._yscale = 100 - this.mMagnitude.y / 2 + this.mMagnitude.y / 2 * Math.cos(this.mFrameMotion.y * 2);
      this.mContainer.roof._yscale = 100 - this.mMagnitude.y / 4 + this.mMagnitude.y / 4 * Math.cos(this.mFrameMotion.y * 2);
      this.mContainer.roof.windshield._yscale = 100 + this.mMagnitude.y * 6 + this.mMagnitude.y * 6 * Math.sin(this.mFrameMotion.y);
      if(!this.mSplashing)
      {
         if(this.mFrameMotion.x > 0.4)
         {
            _loc2_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_FRONT];
            _loc5_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_REAR];
            this.createDirt(_loc2_.x, _loc2_.y);
            this.createDirt(_loc5_.x, _loc5_.y);
         }
         else if(this.mFrameMotion.x < -0.4)
         {
            _loc3_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_FRONT];
            _loc4_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_REAR];
            this.createDirt(_loc3_.x, _loc3_.y);
            this.createDirt(_loc4_.x, _loc4_.y);
         }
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
      if(this.mTotalVelocity < this.MAX_VELOCITY)
      {
         this.mTotalVelocity += this.ACCELERATION;
         this.peelOut();
      }
      else if(this.mTotalVelocity > this.MAX_VELOCITY)
      {
         this.mTotalVelocity -= this.ACCELERATION;
         this.peelOut();
      }
   }
   function peelOut()
   {
      if(Math.abs(this.mTotalVelocity) < 6 && !this.mSplashing)
      {
         _loc2_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_FRONT];
         _loc3_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_FRONT];
         _loc5_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_REAR];
         _loc4_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_REAR];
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
   function checkFenceHits(container, clips)
   {
      if(this.mTotalVelocity > 5)
      {
         _loc3_ = undefined;
         for(_loc2_ = 0; _loc2_ < clips.length; _loc2_++)
         {
            _loc3_ = clips[_loc2_];
            if(CollisionDetection.checkForCollision(this.mContainer, _loc3_))
            {
               utils.ArrayUtils.removeElement(_loc3_, clips);
               this.fenceDestroyed(_loc3_);
            }
         }
      }
   }
   function checkBumpHits(terrain)
   {
      if(this.mBumpImpact > 0 && this.mTotalVelocity > 10)
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         return;
      }
      if(Math.abs(this.mTotalVelocity) > 1)
      {
         if(CollisionDetection.checkForCollision(this.mContainer, terrain) && this.mBumpImpact < this.getVelocityFactor() * 60)
         {
            this.mBumpImpact = this.getVelocityFactor() * 40;
         }
      }
   }
   function checkTerrainHits(terrain)
   {
      this.localizeCollisionPoints();
      this.mCurrentCollisions = new Array(false, false, false, false);
      var _loc2_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT];
      var _loc3_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT];
      var _loc5_ = this.mCollisionPoints[jeep.mapElement.Jeep.FRONT];
      var _loc4_ = this.mCollisionPoints[jeep.mapElement.Jeep.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc2_.x + this.mMapContainer._x, _loc2_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[jeep.mapElement.Jeep.LEFT] = true;
         this.createDirt(_loc2_.x, _loc2_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + this.mMapContainer._x, _loc3_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[jeep.mapElement.Jeep.RIGHT] = true;
         this.createDirt(_loc3_.x, _loc3_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x + this.mMapContainer._x, _loc5_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = -this.COLLISION_SPEED;
         this.mCurrentCollisions[jeep.mapElement.Jeep.FRONT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x + this.mMapContainer._x, _loc4_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = this.COLLISION_SPEED;
         this.mCurrentCollisions[jeep.mapElement.Jeep.REAR] = true;
      }
      if(this.mAutoPilot && (this.mCurrentCollisions[jeep.mapElement.Jeep.FRONT] || this.mCurrentCollisions[jeep.mapElement.Jeep.REAR]))
      {
         this.reachedTarget();
      }
   }
   function checkWaterHits(terrain)
   {
      this.mSplashing = false;
      if(Math.abs(this.mTotalVelocity) < 1)
      {
         return;
      }
      var _loc3_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_FRONT];
      var _loc4_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_FRONT];
      var _loc6_ = this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_REAR];
      var _loc5_ = this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_REAR];
      var _loc2_ = false;
      var _loc9_ = undefined;
      var _loc8_ = undefined;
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
      if(CollisionDetection.pointHitTest(terrain, _loc6_.x + this.mMapContainer._x, _loc6_.y + this.mMapContainer._y))
      {
         _loc2_ = true;
         this.createSplash(_loc6_.x, _loc6_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x + this.mMapContainer._x, _loc5_.y + this.mMapContainer._y))
      {
         _loc2_ = true;
         this.createSplash(_loc5_.x, _loc5_.y);
      }
      if(_loc2_ && this.mTotalVelocity > 10)
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
      }
      if(_loc2_)
      {
         this.mSplashing = true;
      }
   }
   function setMapContainer(container)
   {
      this.mMapContainer = container;
   }
   function createDirt(x, y) /*: 18 17 16 */
   {
      if(Math.abs(this.mVelocity.x) == 0 && Math.abs(this.mVelocity.y) == 0)
      {
         return;
      }
      var _loc2_ = 5;
      var _loc3_ = 3.2;
      var _loc11_ = utils.Utils.getRandomNumber(x - _loc2_, x + _loc2_);
      var _loc10_ = utils.Utils.getRandomNumber(y - _loc2_, y + _loc2_);
      var _loc9_ = utils.Utils.getRandomNumber(-_loc3_, _loc3_);
      var _loc8_ = utils.Utils.getRandomNumber(-_loc3_, _loc3_);
      var _loc6_ = utils.Utils.getRandomNumber(60, 120);
      var _loc5_ = this.mEffectsClip.getNextHighestDepth();
      var _loc7_ = "dirt";
      if(Math.random() > 0.4)
      {
         _loc7_ = "dirt2";
      }
      var _loc4_ = this.mEffectsClip.attachMovie(_loc7_, "dirt" + _loc5_, _loc5_, {_x: _loc11_, _y: _loc10_, _xscale: _loc6_, _yscale: _loc6_});
      _loc4_.vx = _loc9_;
      _loc4_.vy = _loc8_;
      _loc4_.onEnterFrame = Delegate.create(this, this.moveDirt, _loc4_);
   }
   function moveDirt(clip)
   {
      clip._x += clip.vx;
      clip._y += clip.vy;
      clip.vx *= 0.8;
      clip.vy *= 0.8;
      clip._xscale -= 5;
      clip._yscale -= 5;
      if(clip._xscale < 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function createSplash(x, y, minScale, maxScale, splashSpeed) /*: 11 10 9 7 6 3 */
   {
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      var _loc8_ = 2;
      if(minScale == undefined)
      {
         minScale = 75 * this.getVelocityFactor();
      }
      if(maxScale == undefined)
      {
         maxScale = 160 * this.getVelocityFactor();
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
   function fenceDestroyed(container)
   {
      var _loc9_ = undefined;
      var _loc2_ = undefined;
      var _loc8_ = 7;
      var _loc7_ = 50;
      var _loc6_ = 100;
      var _loc5_ = 22 * this.getVelocityFactor();
      var _loc4_ = utils.SceneUtils.getElementsInContainer(container, "fence", "movieclip");
      for(var _loc3_ = 0; _loc3_ <= _loc4_.length; _loc3_++)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc2_.vx = this.mVelocity.x * 1.5;
         _loc2_.vy = this.mVelocity.y * 1.5;
         _loc2_.rotationVelocity = utils.Utils.getRandomNumber(-_loc5_, _loc5_);
         _loc2_.onEnterFrame = Delegate.create(this, this.moveFencePiece, _loc2_);
      }
   }
   function moveFencePiece(clip)
   {
      var _loc2_ = false;
      clip._x += clip.vx;
      clip._y += clip.vy;
      if(Math.abs(clip.vx) > 0.01 || Math.abs(clip.vy) > 0.01)
      {
         _loc2_ = true;
         clip.vx *= 0.8;
         clip.vy *= 0.8;
      }
      if(Math.abs(clip.rotationVelocity) > 0.01)
      {
         _loc2_ = true;
         clip._rotation += clip.rotationVelocity;
         clip.rotationVelocity *= 0.8;
      }
      if(!_loc2_)
      {
         delete clip.onEnterFrame;
      }
   }
   function createDust()
   {
      var _loc2_ = undefined;
      if(this.mTotalVelocity > 0)
      {
         _loc2_ = this.mCollisionPoints[jeep.mapElement.Jeep.REAR];
      }
      else
      {
         _loc2_ = this.mCollisionPoints[jeep.mapElement.Jeep.FRONT];
      }
      this.addDustCloud(_loc2_.x, _loc2_.y);
   }
   function stopDust()
   {
      this.mTimer.clearTimer(this.mDustInt);
   }
   function startDust(rate)
   {
      this.mDustInt = this.mTimer.setTimer(rate, Delegate.create(this, this.createDust));
   }
   function addDustCloud(x, y) /*: 23 22 21 */
   {
      var _loc4_ = this.DUST_RATE;
      if(Math.abs(this.mTotalVelocity) > this.MIN_DUST_SPEED && !this.mSplashing)
      {
         _loc2_ = this.getVelocityFactor();
         if(_loc2_ < 0.5)
         {
            _loc2_ = 0.5;
         }
         _loc3_ = 10 * _loc2_ + 5;
         _loc10_ = x + utils.Utils.getRandomNumber(-_loc3_, _loc3_);
         _loc9_ = y + utils.Utils.getRandomNumber(-_loc3_, _loc3_);
         _loc8_ = this.mEffectsClip.getNextHighestDepth();
         _loc7_ = utils.Utils.getRandomNumber(30, 80) * _loc2_;
         _loc6_ = utils.Utils.getRandomNumber(150, 230) * _loc2_;
         _loc5_ = this.mEffectsClip.attachMovie("dust", "dust" + _loc8_, _loc8_, {_x: _loc10_, _y: _loc9_, _xscale: _loc7_, _yscale: _loc7_});
         _loc5_._alpha = 80;
         caurina.transitions.Tweener.addTween(_loc5_, {_alpha: 0, _xscale: _loc6_, _yscale: _loc6_, _rotation: 100, time: 0.65, transition: "easeOutSine", onComplete: Delegate.create(this, this.removeClip), onCompleteParams: [_loc5_]});
         _loc4_ = this.DUST_RATE - this.DUST_RATE * _loc2_;
         if(_loc4_ < 0.01)
         {
            _loc4_ = 0.01;
         }
      }
      this.startDust(_loc4_);
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function localizeCollisionPoints()
   {
      this.mCollisionPoints = new Array();
      this.mCollisionPoints[jeep.mapElement.Jeep.LEFT] = new flash.geom.Point(-25, 0);
      this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT] = new flash.geom.Point(25, 0);
      this.mCollisionPoints[jeep.mapElement.Jeep.FRONT] = new flash.geom.Point(0, -58);
      this.mCollisionPoints[jeep.mapElement.Jeep.REAR] = new flash.geom.Point(0, 50);
      this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_FRONT] = new flash.geom.Point(-25, -10);
      this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_FRONT] = new flash.geom.Point(25, -10);
      this.mCollisionPoints[jeep.mapElement.Jeep.LEFT_REAR] = new flash.geom.Point(-25, 40);
      this.mCollisionPoints[jeep.mapElement.Jeep.RIGHT_REAR] = new flash.geom.Point(25, 40);
      for(var _loc2_ = 0; _loc2_ < this.mCollisionPoints.length; _loc2_++)
      {
         this.mContainer.localToGlobal(this.mCollisionPoints[_loc2_]);
         this.mCollisionPoints[_loc2_].x -= this.mMapContainer._x + com.poptropica.models.PopModelConst.__get__gameplayX();
         this.mCollisionPoints[_loc2_].y -= this.mMapContainer._y + com.poptropica.models.PopModelConst.__get__gameplayY();
      }
   }
}
