class entity.Rover extends entity.VehicleBase
{
   var GRAPHICS_UPDATE_RATE = 0.3;
   var DUST_RATE = 0.5;
   var MIN_DUST_SPEED = 2;
   var JUMP_SCALE_RATE = 5;
   var BASE_SHADOW_OFFSET = 5;
   var TARGET_SCALE_RATE = 2;
   var BUMP_FRICTION = 0.9;
   var JUMP_COOLDOWN = 5;
   var _autoPilot = false;
   var _inAir = false;
   var _airTime = 0;
   var _floatTime = 0;
   var _bumpImpact = 0;
   var _bumpRecover = 0;
   var _wheelSpeed = 0;
   var _shadowOffset = entity.Rover.prototype.BASE_SHADOW_OFFSET;
   var _jumpCooldown = 0;
   var _targetScale = 100;
   var _treadMarkWait = 0;
   function Rover(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this._timer = new FrameTimer(undefined, undefined, true);
   }
   function display(container)
   {
      super.display(container);
      trace("sceneRover :: rover clip : " + super.__get__clip());
      this.setup();
   }
   function update() /*: 7 */
   {
      if(this._autoPilot)
      {
         if(utils.Utils.distance(this._targetMapEntity.__get__x(), this._targetMapEntity.__get__y(), super.__get__x(), super.__get__y()) < 125)
         {
            _loc3_ = {type: "ReachedTarget", position: this._target, entity: this._targetMapEntity};
            this.endAutoPilot();
            this.dispatchEvent(_loc3_);
         }
         else
         {
            this._mover.rotateToPosition(this._targetMapEntity.__get__x(), this._targetMapEntity.__get__y());
         }
      }
      else
      {
         this._target.x = super.__get__container()._xmouse;
         this._target.y = super.__get__container()._ymouse;
      }
      this._timer.update();
      if(this.accelerating && !this._inAir)
      {
         super.__get__mover().rotateToPosition(this._target.x, this._target.y);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelFrontLeft, this._target.x, this._target.y);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelFrontRight, this._target.x, this._target.y);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelRearLeft, this._target.x, this._target.y);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelRearRight, this._target.x, this._target.y);
      }
      else
      {
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelFrontLeft);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelFrontRight);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelRearLeft);
         this.snapWheelRotationToPosition(super.__get__clip().chassis.wheelRearRight);
      }
      if(!this._inAir)
      {
         super.__get__mover().applyFriction();
      }
      super.__get__mover().updatePosition();
      this.sync();
      this.updateGraphics();
   }
   function snapWheelRotationToPosition(wheel, x, y) /*: 8 2 7 6 */
   {
      if(x != undefined && y != undefined)
      {
         _loc4_ = Math.atan2(y - super.__get__clip()._y, x - super.__get__clip()._x);
         _loc5_ = Math.round(_loc4_ * 180 / 3.141592653589793);
         _loc3_ = _loc5_ + 90 - super.__get__mover().__get__rotation();
         if(_loc3_ > 45)
         {
            wheel._rotation = 45;
         }
         else if(_loc3_ < -45)
         {
            wheel._rotation = -45;
         }
         else
         {
            wheel._rotation = _loc3_;
         }
      }
      else if(wheel._rotation > 5)
      {
         wheel._rotation -= 2;
      }
      else if(wheel._rotation < 5)
      {
         wheel._rotation += 2;
      }
      else
      {
         wheel._rotation = 0;
      }
   }
   function moveToTarget(target, mapEntity)
   {
      this._autoPilot = true;
      this._target = target;
      if(mapEntity)
      {
         this._targetMapEntity = mapEntity;
      }
   }
   function endAutoPilot()
   {
      this._autoPilot = false;
      this._targetMapEntity = null;
   }
   function checkBumpHits(terrain)
   {
      if(!this._inAir)
      {
         if(this._bumpImpact > 0 && super.__get__mover().__get__velocityFactor() > 0.5)
         {
            super.__get__mover().applyFriction(this.BUMP_FRICTION);
            return;
         }
         if(super.__get__mover().__get__velocityFactor() > 0.2)
         {
            if(CollisionDetection.checkForCollision(super.__get__clip(), terrain) && this._bumpImpact < super.__get__mover().__get__velocityFactor() * 60)
            {
               if(super.__get__mover().__get__velocityFactor() > 0.65 && this._jumpCooldown < 1)
               {
                  this.jump(7);
               }
               else
               {
                  this._bumpImpact = super.__get__mover().__get__velocityFactor() * 40;
               }
            }
         }
         if(this._jumpCooldown > 0)
         {
            this._jumpCooldown--;
         }
      }
   }
   function jump(lift)
   {
      this._inAir = true;
      this._airTime = super.__get__mover().__get__velocityFactor() * (lift * 2);
      this._floatTime = super.__get__mover().__get__velocityFactor() * lift;
   }
   function checkHeightHits(terrain, high)
   {
      if(CollisionDetection.pointHitTest(terrain, super.__get__x() + this._fx._parent._x, super.__get__y() + this._fx._parent._y))
      {
         if(high)
         {
            this._targetScale = 120;
         }
         else
         {
            this._targetScale = 80;
         }
      }
      else if(high && this._targetScale == 120 || !high && this._targetScale == 80)
      {
         this._targetScale = 100;
      }
   }
   function checkTerrainHits(terrain)
   {
      if(!this._inAir || super.__get__clip()._xscale < this._targetScale * 1.25 && this._inAir)
      {
         super.checkTerrainHits(terrain);
      }
   }
   function setup()
   {
      this._treads = new Array();
      this._frameImpact = new flash.geom.Point(12, 0);
      this._frameMotion = new flash.geom.Point(0, 0);
      super.__get__clip().chassis.by = super.__get__clip().chassis._y;
      super.__get__clip().hull.by = super.__get__clip().hull._y;
      super.__get__clip().top.by = super.__get__clip().top._y;
      super.__get__clip().roof.by = super.__get__clip().roof._y;
      this._shadow = this._fxBackground.attachMovie("roverShadow", "roverShadow", this._fxBackground.getNextHighestDepth());
      this.createDust();
   }
   function setWheelSpeed(speed)
   {
      super.__get__clip().chassis.wheelFrontLeft.speed = speed;
      super.__get__clip().chassis.wheelFrontRight.speed = speed;
      super.__get__clip().chassis.wheelRearLeft.speed = speed;
      super.__get__clip().chassis.wheelRearRight.speed = speed;
   }
   function updateWheels()
   {
      super.__get__clip().chassis.wheelFrontLeft.update();
      super.__get__clip().chassis.wheelFrontRight.update();
      super.__get__clip().chassis.wheelRearLeft.update();
      super.__get__clip().chassis.wheelRearRight.update();
   }
   function updateGraphics()
   {
      this.updateFrameMotion();
      this.updateFrameImpact();
      super.__get__clip().roof.bigDish._rotation += 2;
      if(!this._inAir)
      {
         super.__get__clip().chassis._y = super.__get__clip().chassis.by - this._frameImpact.y / 8 * Math.sin(this._frameMotion.y);
         super.__get__clip().hull._y = super.__get__clip().hull.by + this._frameImpact.y / 6 * Math.sin(this._frameMotion.y);
         super.__get__clip().top._y = super.__get__clip().top.by + this._frameImpact.y / 2 * Math.sin(this._frameMotion.y);
         super.__get__clip().roof._y = super.__get__clip().roof.by + this._frameImpact.y * Math.sin(this._frameMotion.y);
         super.__get__clip().chassis._x = (0 - this._frameImpact.x / 8) * Math.sin(this._frameMotion.x);
         super.__get__clip().hull._x = this._frameImpact.x / 6 * Math.sin(this._frameMotion.x);
         super.__get__clip().top._x = this._frameImpact.x / 4 * Math.sin(this._frameMotion.x);
         super.__get__clip().roof._x = this._frameImpact.x * Math.sin(this._frameMotion.x);
         super.__get__clip().top._yscale = 100 - this._frameImpact.y / 2 + this._frameImpact.y / 2 * Math.cos(this._frameMotion.y * 2);
         super.__get__clip().roof._yscale = 100 - this._frameImpact.y / 4 + this._frameImpact.y / 4 * Math.cos(this._frameMotion.y * 2);
         _loc6_ = this._collisionPoints[entity.VehicleBase.RIGHT_FRONT];
         _loc3_ = this._collisionPoints[entity.VehicleBase.RIGHT_REAR];
         _loc5_ = this._collisionPoints[entity.VehicleBase.LEFT_FRONT];
         _loc4_ = this._collisionPoints[entity.VehicleBase.LEFT_REAR];
         if(this._frameMotion.x > 0.4)
         {
            this.createDirt(_loc5_.x, _loc5_.y);
            this.createDirt(_loc4_.x, _loc4_.y);
         }
         else if(this._frameMotion.x < -0.4)
         {
            this.createDirt(_loc6_.x, _loc6_.y);
            this.createDirt(_loc3_.x, _loc3_.y);
         }
         if(this.accelerating)
         {
            if(super.__get__mover().__get__velocityFactor() < 0.5)
            {
               this.createDirt(_loc4_.x, _loc4_.y);
               this.createDirt(_loc3_.x, _loc3_.y);
            }
            else if(Math.random() > 0.75)
            {
               _loc7_ = utils.Utils.pickRandomElement([_loc6_, _loc3_, _loc5_, _loc4_]);
               this.createDirt(_loc7_.x, _loc7_.y);
            }
         }
         this.updateToTargetScale(super.__get__clip());
      }
      else if(this._airTime > 0)
      {
         this._airTime--;
         super.__get__clip()._xscale += this.JUMP_SCALE_RATE;
         super.__get__clip()._yscale += this.JUMP_SCALE_RATE;
         this._shadowOffset += this.JUMP_SCALE_RATE;
      }
      else if(this._floatTime > 0)
      {
         this._floatTime--;
      }
      else if(super.__get__clip()._xscale > this._targetScale || super.__get__clip()._yscale > this._targetScale)
      {
         super.__get__clip()._xscale -= this.JUMP_SCALE_RATE * 0.5;
         super.__get__clip()._yscale -= this.JUMP_SCALE_RATE * 0.5;
         this._shadowOffset -= this.JUMP_SCALE_RATE * 0.5;
         if(this._shadowOffset < this.BASE_SHADOW_OFFSET)
         {
            this._shadowOffset = this.BASE_SHADOW_OFFSET;
         }
      }
      else
      {
         this._floatTime = 0;
         this._airTime = 0;
         this._inAir = false;
         super.__get__clip()._xscale = this._targetScale;
         super.__get__clip()._yscale = this._targetScale;
         this._shadowOffset = this.BASE_SHADOW_OFFSET;
         this._jumpCooldown = this.JUMP_COOLDOWN;
      }
      this.updateShadow();
      this.syncWheels();
   }
   function updateShadow()
   {
      this.updateToTargetScale(this._shadow);
      this._shadow._rotation = super.__get__clip()._rotation;
      this._shadow._x = super.__get__clip()._x - this._shadowOffset;
      this._shadow._y = super.__get__clip()._y - this._shadowOffset;
   }
   function createDust()
   {
      var _loc3_ = undefined;
      if(super.__get__mover().__get__totalVelocity() > 0)
      {
         _loc3_ = this._collisionPoints[entity.VehicleBase.REAR];
      }
      else
      {
         _loc3_ = this._collisionPoints[entity.VehicleBase.FRONT];
      }
      this.addDustCloud(_loc3_.x, _loc3_.y);
   }
   function stopDust()
   {
      this._timer.clearTimer(this._dustTimerID);
   }
   function startDust(rate)
   {
      this._dustTimerID = this._timer.setTimer(rate, Delegate.create(this, this.createDust));
   }
   function addDustCloud(x, y) /*: 22 20 18 */
   {
      var _loc5_ = this.DUST_RATE;
      if(Math.abs(super.__get__mover().__get__totalVelocity()) > this.MIN_DUST_SPEED && !this._inAir)
      {
         x -= this._fx._parent._x;
         y -= this._fx._parent._y;
         _loc3_ = super.__get__mover().__get__velocityFactor();
         if(_loc3_ < 0.5)
         {
            _loc3_ = 0.5;
         }
         _loc4_ = 10 * _loc3_ + 5;
         _loc11_ = x + utils.Utils.getRandomNumber(-_loc4_, _loc4_);
         _loc10_ = y + utils.Utils.getRandomNumber(-_loc4_, _loc4_);
         _loc8_ = this._fx.getNextHighestDepth();
         _loc7_ = utils.Utils.getRandomNumber(this._targetScale - 50, this._targetScale) * _loc3_;
         _loc6_ = utils.Utils.getRandomNumber(this._targetScale + 80, this._targetScale + 160) * _loc3_;
         _loc9_ = this._fx.attachMovie("dust", "dust" + _loc8_, _loc8_, {_x: _loc11_, _y: _loc10_, _xscale: _loc7_, _yscale: _loc7_});
         caurina.transitions.Tweener.addTween(_loc9_, {_alpha: 0, _xscale: _loc6_, _yscale: _loc6_, time: 0.65, transition: "linear", onComplete: Delegate.create(this, this.removeClip, _loc9_)});
         _loc5_ = this.DUST_RATE - this.DUST_RATE * _loc3_;
         if(_loc5_ < 0.01)
         {
            _loc5_ = 0.01;
         }
      }
      this.startDust(_loc5_);
   }
   function addTireTread(x, y, rotation) /*: 13 6 5 12 */
   {
      if(!this._inAir)
      {
         if(this._treads.length > 60)
         {
            _loc4_ = this._treads.shift();
            <MovieClip>(_loc4_).removeMovieClip();
         }
         x -= this._fxBackground._parent._x;
         y -= this._fxBackground._parent._y;
         x += utils.Utils.getRandomNumber(-3, 3);
         y += utils.Utils.getRandomNumber(-3, 3);
         treadClip._alpha = utils.Utils.getRandomNumber(80, 100);
         _loc3_ = this._fxBackground.getNextHighestDepth();
         var treadClip = this._fxBackground.attachMovie("treadMark", "treadMark" + _loc3_, _loc3_, {_x: x, _y: y, _rotation: rotation, _xscale: super.__get__clip()._xscale, _yscale: super.__get__clip()._yscale});
         this._treads.push(treadClip);
      }
   }
   function createDirt(x, y) /*: 19 14 13 */
   {
      if(super.__get__mover().__get__totalVelocity() == 0 || this._inAir)
      {
         return;
      }
      x -= this._fx._parent._x;
      y -= this._fx._parent._y;
      var _loc3_ = 5;
      var _loc4_ = 3.2;
      var _loc12_ = utils.Utils.getRandomNumber(x - _loc3_, x + _loc3_);
      var _loc11_ = utils.Utils.getRandomNumber(y - _loc3_, y + _loc3_);
      var _loc10_ = utils.Utils.getRandomNumber(-_loc4_, _loc4_);
      var _loc9_ = utils.Utils.getRandomNumber(-_loc4_, _loc4_);
      var _loc7_ = utils.Utils.getRandomNumber(this._targetScale - 40, this._targetScale + 20);
      var _loc6_ = this._fx.getNextHighestDepth();
      var _loc8_ = "dirt";
      if(Math.random() > 0.4)
      {
         _loc8_ = "dirt2";
      }
      var _loc5_ = this._fx.attachMovie(_loc8_, "dirt" + _loc6_, _loc6_, {_x: _loc12_, _y: _loc11_, _xscale: _loc7_, _yscale: _loc7_});
      _loc5_.vx = _loc10_;
      _loc5_.vy = _loc9_;
      _loc5_.onEnterFrame = Delegate.create(this, this.moveDirt, _loc5_);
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
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function syncWheels()
   {
      if(this.accelerating)
      {
         if(this._wheelSpeed < 3)
         {
            this._wheelSpeed += 0.2;
         }
         this.setWheelSpeed(this._wheelSpeed);
      }
      else if(super.__get__mover().__get__velocityFactor() > 0)
      {
         _loc3_ = super.__get__mover().__get__velocityFactor() * 4;
         if(_loc3_ > 3)
         {
            _loc3_ = 3;
         }
         this._wheelSpeed = _loc3_;
         this.setWheelSpeed(this._wheelSpeed);
      }
      else if(this._wheelSpeed != 0)
      {
         if(this._wheelSpeed > 0)
         {
            this._wheelSpeed -= 0.2;
         }
         else
         {
            this._wheelSpeed = 0;
         }
         this.setWheelSpeed(this._wheelSpeed);
      }
      if(this._wheelSpeed > 0)
      {
         this.updateWheels();
      }
      if(super.__get__mover().__get__velocityFactor() > 0)
      {
         this.createTreadMark();
      }
   }
   function createTreadMark()
   {
      if(this._treadMarkWait <= 0)
      {
         _loc3_ = super.__get__mover().__get__velocityFactor();
         if(_loc3_ > 0.75)
         {
            _loc3_ = 1;
         }
         this._treadMarkWait = Math.round(5 - 4 * _loc3_);
         this.addTireTread(this._collisionPoints[entity.VehicleBase.RIGHT_FRONT].x, this._collisionPoints[entity.VehicleBase.RIGHT_FRONT].y, super.__get__mover().__get__rotation());
         this.addTireTread(this._collisionPoints[entity.VehicleBase.LEFT_FRONT].x, this._collisionPoints[entity.VehicleBase.LEFT_FRONT].y, super.__get__mover().__get__rotation());
         this.addTireTread(this._collisionPoints[entity.VehicleBase.RIGHT_REAR].x, this._collisionPoints[entity.VehicleBase.RIGHT_REAR].y, super.__get__mover().__get__rotation());
         this.addTireTread(this._collisionPoints[entity.VehicleBase.LEFT_REAR].x, this._collisionPoints[entity.VehicleBase.LEFT_REAR].y, super.__get__mover().__get__rotation());
      }
      else
      {
         this._treadMarkWait--;
      }
   }
   function updateFrameMotion()
   {
      var _loc5_ = 0.1 * super.__get__mover().__get__velocityFactor();
      var _loc4_ = 0;
      if(super.__get__mover().__get__rotationVelocity() < -1)
      {
         _loc4_ = -1;
      }
      else if(super.__get__mover().__get__rotationVelocity() > 1)
      {
         _loc4_ = 1;
      }
      if(_loc4_ < 0 && super.__get__mover().__get__velocityFactor() > 0.35)
      {
         if(this._frameMotion.x < super.__get__mover().__get__velocityFactor())
         {
            this._frameMotion.x += _loc5_;
         }
      }
      else if(_loc4_ > 0 && super.__get__mover().__get__velocityFactor() > 0.35)
      {
         if(this._frameMotion.x > -super.__get__mover().__get__velocityFactor())
         {
            this._frameMotion.x -= _loc5_;
         }
      }
      else if(this._frameMotion.x != 0)
      {
         _loc3_ = _loc5_;
         if(_loc3_ < 0.04)
         {
            _loc3_ = 0.06;
         }
         if(this._frameMotion.x > _loc3_)
         {
            this._frameMotion.x -= _loc3_;
         }
         else if(this._frameMotion.x < -_loc3_)
         {
            this._frameMotion.x += _loc3_;
         }
         else
         {
            this._frameMotion.x = 0;
         }
      }
      if(!this._inAir)
      {
         this._frameMotion.y += this.GRAPHICS_UPDATE_RATE;
      }
   }
   function updateFrameImpact()
   {
      if(this._bumpImpact > 0)
      {
         this._bumpRecover = 12;
         this._frameImpact.y = super.__get__mover().__get__velocityFactor() * 10;
         this._bumpImpact -= 1;
      }
      else if(this._bumpRecover > 3)
      {
         this._frameImpact.y = super.__get__mover().__get__velocityFactor() * this._bumpRecover;
         this._bumpRecover -= 1;
      }
      else
      {
         this._frameImpact.y = super.__get__mover().__get__velocityFactor() * 3;
      }
   }
   function updateToTargetScale(clip)
   {
      if(clip._xscale < this._targetScale)
      {
         clip._xscale += this.TARGET_SCALE_RATE;
         clip._yscale += this.TARGET_SCALE_RATE;
         if(clip._xscale > this._targetScale)
         {
            clip._xscale = this._targetScale;
            clip._yscale = this._targetScale;
         }
      }
      else if(clip._xscale > this._targetScale)
      {
         clip._xscale -= this.TARGET_SCALE_RATE;
         clip._yscale -= this.TARGET_SCALE_RATE;
         if(clip._xscale < this._targetScale)
         {
            clip._xscale = this._targetScale;
            clip._yscale = this._targetScale;
         }
      }
   }
   function set fx(fx)
   {
      this._fx = fx;
   }
   function set fxBackground(fx)
   {
      this._fxBackground = fx;
   }
}
