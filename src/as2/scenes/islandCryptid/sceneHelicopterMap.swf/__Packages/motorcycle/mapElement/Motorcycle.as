class motorcycle.mapElement.Motorcycle extends shared.mapElement.MapElement
{
   var mTotalVelocity = 0;
   var mAutoPilot = false;
   var mFrameMotion = 0;
   var mSplashing = false;
   var mInitFrameRotation = 0;
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   var MAX_VELOCITY = 10;
   var MAX_REVERSE_VELOCITY = -2;
   var MIN_VELOCITY = 0.2;
   var ROTATE_RATE = motorcycle.mapElement.Motorcycle.prototype.MAX_VELOCITY * 0.5;
   var FRICTION = 0.94;
   var BRAKE_FRICTION = 0.5;
   var ACCELERATION = 0.5;
   var TURNING_ACCELERATION = 0.75;
   var REVERSE_ACCELERATION = 0.5;
   var MIN_TURNING_VELOCITY = 0.5;
   var COLLISION_DECELERATION = 0.85;
   var COLLISION_SPEED = 1;
   var GRAPHICS_UPDATE_RATE = 0.3;
   var DUST_RATE = 600;
   var MIN_DUST_SPEED = 2;
   function Motorcycle(scope, position, asset)
   {
      super(scope, position, asset);
      mx.events.EventDispatcher.initialize(this);
      this.mStatic = false;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      this.mCurrentCollisions = new Array(false, false, false, false);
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
      var _loc3_ = super.display(scope);
      this.initGraphics();
      this.mMouseRotate = new shared.MouseRotate(this.mScope, _loc3_, this.ROTATE_RATE);
      return _loc3_;
   }
   function resetPlayer(position)
   {
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTargetMapElement = null;
      this.mFrameMotion = 0;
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
      var _loc11_ = Math.abs(this.mTotalVelocity);
      var _loc2_ = this.getVelocityFactor();
      var _loc3_ = _loc2_;
      var _loc6_ = this.mMouseRotate.getTurnDirection();
      if(_loc2_ < 0.75)
      {
         _loc2_ = 0.75;
      }
      if(this.checkCurrentCollision(motorcycle.mapElement.Motorcycle.LEFT))
      {
         this.mContainer._rotation += this.ROTATE_RATE * 0.75 * _loc2_;
      }
      else if(this.checkCurrentCollision(motorcycle.mapElement.Motorcycle.RIGHT))
      {
         this.mContainer._rotation -= this.ROTATE_RATE * 0.75 * _loc2_;
      }
      else if(_loc11_ > this.MIN_TURNING_VELOCITY)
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
      if(this.checkCurrentCollision(motorcycle.mapElement.Motorcycle.FRONT) || this.checkCurrentCollision(motorcycle.mapElement.Motorcycle.REAR))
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
      return _loc2_ / this.MAX_VELOCITY;
   }
   function reachedTarget() /*: 5 */
   {
      this.dispatchEvent({type: "ReachedTarget", position: this.mTarget, mapElement: this.mTargetMapElement});
      this.endAutoPilot();
   }
   function initGraphics()
   {
      this.mFrameMotion = 0;
      this.mInitFrameRotation = this.mContainer.steering._rotation;
   }
   function updateGraphics()
   {
      this.mContainer.steering._rotation = this.mInitFrameRotation - this.mFrameMotion;
      this.mContainer.head._x = this.mFrameMotion * 0.4;
      this.mContainer.body._x = this.mFrameMotion * 0.2;
      this.mContainer.head._rotation = this.mContainer.body._rotation = (this.mInitFrameRotation - this.mFrameMotion) * 0.8;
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
         _loc2_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.REAR];
         this.createDirt(_loc2_.x, _loc2_.y);
      }
   }
   function reverse()
   {
      if(this.mTotalVelocity > this.MAX_REVERSE_VELOCITY)
      {
         this.mTotalVelocity -= this.REVERSE_ACCELERATION;
         this.peelOut();
      }
   }
   function applyFriction(friction)
   {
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
   function checkTerrainHits(terrain)
   {
      this.localizeCollisionPoints();
      this.mCurrentCollisions = new Array(false, false, false, false);
      var _loc2_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.LEFT];
      var _loc3_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.RIGHT];
      var _loc5_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.FRONT];
      var _loc4_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc2_.x + this.mMapContainer._x, _loc2_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[motorcycle.mapElement.Motorcycle.LEFT] = true;
         this.createDirt(_loc2_.x, _loc2_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + this.mMapContainer._x, _loc3_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[motorcycle.mapElement.Motorcycle.RIGHT] = true;
         this.createDirt(_loc3_.x, _loc3_.y);
      }
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x + this.mMapContainer._x, _loc5_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = -this.COLLISION_SPEED;
         this.mCurrentCollisions[motorcycle.mapElement.Motorcycle.FRONT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x + this.mMapContainer._x, _loc4_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = this.COLLISION_SPEED;
         this.mCurrentCollisions[motorcycle.mapElement.Motorcycle.REAR] = true;
      }
      if(this.mAutoPilot && (this.mCurrentCollisions[motorcycle.mapElement.Motorcycle.FRONT] || this.mCurrentCollisions[motorcycle.mapElement.Motorcycle.REAR]))
      {
         this.reachedTarget();
      }
   }
   function checkGoalHits(goal)
   {
      return this.mContainer.hitTest(goal);
   }
   function checkWaterHits(terrain)
   {
      this.mSplashing = false;
      var _loc2_ = false;
      var _loc3_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.FRONT];
      var _loc4_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.REAR];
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
   function createDirt(x, y) /*: 18 16 15 */
   {
      if(Math.abs(this.mVelocity.x) == 0 && Math.abs(this.mVelocity.y) == 0)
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
         minScale = 75 * this.getVelocityFactor();
      }
      if(maxScale == undefined)
      {
         maxScale = 125 * this.getVelocityFactor();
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
      var _loc2_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.REAR];
      if(this.mTotalVelocity < 0)
      {
         _loc2_ = this.mCollisionPoints[motorcycle.mapElement.Motorcycle.FRONT];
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
         _loc3_ = this.getVelocityFactor();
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
      this.mCollisionPoints[motorcycle.mapElement.Motorcycle.LEFT] = new flash.geom.Point(-15, 0);
      this.mCollisionPoints[motorcycle.mapElement.Motorcycle.RIGHT] = new flash.geom.Point(15, 0);
      this.mCollisionPoints[motorcycle.mapElement.Motorcycle.FRONT] = new flash.geom.Point(0, -40);
      this.mCollisionPoints[motorcycle.mapElement.Motorcycle.REAR] = new flash.geom.Point(0, 40);
      for(var _loc2_ = 0; _loc2_ < this.mCollisionPoints.length; _loc2_++)
      {
         this.mContainer.localToGlobal(this.mCollisionPoints[_loc2_]);
         this.mCollisionPoints[_loc2_].x -= this.mMapContainer._x + com.poptropica.models.PopModelConst.__get__gameplayX();
         this.mCollisionPoints[_loc2_].y -= this.mMapContainer._y + com.poptropica.models.PopModelConst.__get__gameplayY();
      }
   }
}
