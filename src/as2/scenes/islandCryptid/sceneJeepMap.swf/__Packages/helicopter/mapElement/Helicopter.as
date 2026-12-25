class helicopter.mapElement.Helicopter extends shared.mapElement.MapElement
{
   var mTotalVelocity = 0;
   var mAutoPilot = false;
   var mFrameMotion = 0;
   var mInitFrameRotation = 0;
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   var MAX_VELOCITY = 10;
   var MAX_REVERSE_VELOCITY = -2;
   var MIN_VELOCITY = 0.2;
   var ROTATE_RATE = 3.5;
   var FRICTION = 0.95;
   var BRAKE_FRICTION = 0.5;
   var ACCELERATION = 0.35;
   var TURNING_ACCELERATION = 0.35;
   var REVERSE_ACCELERATION = 0.5;
   var MIN_TURNING_VELOCITY = 0;
   var COLLISION_DECELERATION = 0.85;
   var COLLISION_SPEED = 1;
   var GRAPHICS_UPDATE_RATE = 0.1;
   var DUST_RATE = 600;
   var MIN_DUST_SPEED = 2;
   var mIsHuman = false;
   function Helicopter(scope, position, asset, isHuman) /*: 7 3 5 6 4 */
   {
      super(scope, position, asset);
      mx.events.EventDispatcher.initialize(this);
      this.mIsHuman = isHuman;
      this.mStatic = false;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      this.mCurrentCollisions = new Array(false, false, false, false);
      this.display(scope);
      this.mEffectsClip = this.mScope.createEmptyMovieClip("fx", this.mScope.getNextHighestDepth());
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
      if(!this.mIsHuman)
      {
         this.mMouseRotate.setRotationTargetPosition(new flash.geom.Point(0, 0));
      }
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
   function lockRotationTarget(target)
   {
      this.mMouseRotate.setRotationTargetPosition(target);
   }
   function moveToTarget(target)
   {
      this.mAutoPilot = true;
      this.mTarget = target;
      this.mMouseRotate.setRotationTargetPosition(target);
   }
   function update()
   {
      var _loc6_ = Math.abs(this.mTotalVelocity);
      var _loc5_ = this.getVelocityFactor();
      this.mMouseRotate.update();
      this.mTargetVelocity.x = Math.sin(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      var _loc3_ = Math.abs(this.mVelocity.x - this.mTargetVelocity.x);
      var _loc4_ = Math.abs(this.mVelocity.y - this.mTargetVelocity.y);
      var _loc2_ = this.ACCELERATION;
      if(_loc3_ > this.MIN_VELOCITY)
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
      if(_loc4_ > this.MIN_VELOCITY)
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
         if(flash.geom.Point.distance(this.mTarget, this.getPosition()) < 25)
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
      this.endAutoPilot();
      this.dispatchEvent({type: "ReachedTarget", position: this.mTarget, mapElement: this.mTargetMapElement});
   }
   function initGraphics()
   {
   }
   function updateGraphics()
   {
      var _loc2_ = this.getVelocityFactor() * 14;
      this.mContainer.blade._y = -_loc2_ * 1.7;
      this.mContainer.upper._y = -_loc2_;
      this.mContainer.blade._xscale = 100 - _loc2_;
      this.mContainer.upper._xscale = 100 - _loc2_;
      this.mContainer.lower._xscale = 100 - _loc2_;
      this.mContainer.blade.bladeSpin._rotation -= 32;
      this.mContainer._xscale = this.mContainer._yscale = 100 + 1.5 * Math.sin(this.mFrameMotion);
      this.mFrameMotion += this.GRAPHICS_UPDATE_RATE;
   }
   function endAutoPilot()
   {
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTargetMapElement = null;
      if(this.mIsHuman)
      {
         this.mMouseRotate.setRotationTargetPosition(null);
      }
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
      }
   }
   function reverse()
   {
      if(this.mTotalVelocity > this.MAX_REVERSE_VELOCITY)
      {
         this.mTotalVelocity -= this.REVERSE_ACCELERATION;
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
      var _loc4_ = this.mCollisionPoints[helicopter.mapElement.Helicopter.LEFT];
      var _loc5_ = this.mCollisionPoints[helicopter.mapElement.Helicopter.RIGHT];
      var _loc3_ = this.mCollisionPoints[helicopter.mapElement.Helicopter.FRONT];
      var _loc2_ = this.mCollisionPoints[helicopter.mapElement.Helicopter.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x + this.mMapContainer._x, _loc4_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[helicopter.mapElement.Helicopter.LEFT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x + this.mMapContainer._x, _loc5_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity *= this.COLLISION_DECELERATION;
         this.mCurrentCollisions[helicopter.mapElement.Helicopter.RIGHT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + this.mMapContainer._x, _loc3_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = -this.COLLISION_SPEED;
         this.mCurrentCollisions[helicopter.mapElement.Helicopter.FRONT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc2_.x + this.mMapContainer._x, _loc2_.y + this.mMapContainer._y))
      {
         this.mTotalVelocity = this.COLLISION_SPEED;
         this.mCurrentCollisions[helicopter.mapElement.Helicopter.REAR] = true;
      }
      if(this.mAutoPilot && (this.mCurrentCollisions[helicopter.mapElement.Helicopter.FRONT] || this.mCurrentCollisions[helicopter.mapElement.Helicopter.REAR]))
      {
         this.reachedTarget();
      }
   }
   function checkGoalHits(goal)
   {
      return this.mContainer.hitTest(goal);
   }
   function setMapContainer(container)
   {
      this.mMapContainer = container;
   }
   function setRotationRate(rate)
   {
      this.ROTATE_RATE = rate;
   }
   function setMaxVelocity(velocity)
   {
      this.MAX_VELOCITY = velocity;
   }
   function createDust()
   {
      var _loc2_ = this.mCollisionPoints[helicopter.mapElement.Helicopter.REAR];
      if(this.mTotalVelocity < 0)
      {
         _loc2_ = this.mCollisionPoints[helicopter.mapElement.Helicopter.FRONT];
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
      if(this.mTotalVelocity > this.MIN_DUST_SPEED)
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
      this.mCollisionPoints[helicopter.mapElement.Helicopter.LEFT] = new flash.geom.Point(-15, 0);
      this.mCollisionPoints[helicopter.mapElement.Helicopter.RIGHT] = new flash.geom.Point(15, 0);
      this.mCollisionPoints[helicopter.mapElement.Helicopter.FRONT] = new flash.geom.Point(0, -40);
      this.mCollisionPoints[helicopter.mapElement.Helicopter.REAR] = new flash.geom.Point(0, 40);
      for(var _loc2_ = 0; _loc2_ < this.mCollisionPoints.length; _loc2_++)
      {
         this.mContainer.localToGlobal(this.mCollisionPoints[_loc2_]);
         this.mCollisionPoints[_loc2_].x -= this.mMapContainer._x + com.poptropica.models.PopModelConst.__get__gameplayX();
         this.mCollisionPoints[_loc2_].y -= this.mMapContainer._y + com.poptropica.models.PopModelConst.__get__gameplayY();
      }
   }
}
