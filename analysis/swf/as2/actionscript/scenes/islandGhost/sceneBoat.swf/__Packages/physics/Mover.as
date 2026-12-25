class physics.Mover
{
   var _velocity;
   var _x;
   var _y;
   var _maxVelocity = 15;
   var _minVelocity = 0.01;
   var _friction = 0.96;
   var _rotationFriction = 0.98;
   var _maxRotationVelocity = 4;
   var _minRotationVelocity = 0.01;
   var _angleOffset = 90;
   var _rotationVelocity = 0;
   var _rotation = 0;
   var _acceleration = 0.5;
   var _rotationAcceleration = 0.5;
   var _rotationDeadZone = 5;
   function Mover()
   {
      super();
      this._x = 0;
      this._y = 0;
      this._velocity = new flash.geom.Point(0,0);
   }
   function updatePosition()
   {
      this._x += this._velocity.x;
      this._y += this._velocity.y;
   }
   function applyFriction(friction)
   {
      if(friction == undefined)
      {
         friction = this._friction;
      }
      if(this._velocity.length < this._minVelocity)
      {
         this._velocity.x = 0;
         this._velocity.y = 0;
      }
      else
      {
         this._velocity.x *= friction;
         this._velocity.y *= friction;
      }
   }
   function snapRotationToPosition(x, y)
   {
      var _loc2_ = Math.atan2(y - this._y,x - this._x);
      var _loc3_ = Math.round(_loc2_ * 180 / 3.141592653589793);
      this._rotation = _loc3_ + this._angleOffset;
   }
   function rotateToPosition(x, y)
   {
      var _loc3_ = Math.atan2(y - this._y,x - this._x);
      var _loc4_ = Math.round(_loc3_ * 180 / 3.141592653589793);
      var _loc2_ = this._rotation - (_loc4_ + this._angleOffset);
      if(_loc2_ < -180)
      {
         this._rotation += 360;
         _loc2_ += 360;
      }
      else if(_loc2_ >= 180)
      {
         this._rotation -= 360;
         _loc2_ -= 360;
      }
      if(this._rotationAcceleration < this._maxRotationVelocity)
      {
         if(_loc2_ > this._rotationDeadZone && this._rotationVelocity - this._rotationAcceleration > - this._maxRotationVelocity)
         {
            this._rotationVelocity -= this._rotationAcceleration;
         }
         else if(_loc2_ < - this._rotationDeadZone && this._rotationVelocity + this._rotationAcceleration < this._maxRotationVelocity)
         {
            this._rotationVelocity += this._rotationAcceleration;
         }
         if(Math.abs(this._rotationVelocity) > this._minRotationVelocity)
         {
            this._rotation += this._rotationVelocity;
            this._rotationVelocity *= this._rotationFriction;
         }
         else
         {
            this._rotationVelocity = 0;
         }
      }
      else if(_loc2_ > this._rotationDeadZone)
      {
         this._rotation -= this._maxRotationVelocity;
      }
      else if(_loc2_ < - this._rotationDeadZone)
      {
         this._rotation += this._maxRotationVelocity;
      }
   }
   function accelerateByRotation(acceleration)
   {
      var _loc3_ = Math.sin(this._rotation * 0.017453292519943295) * acceleration;
      var _loc2_ = Math.cos(this._rotation * 0.017453292519943295) * acceleration * -1;
      this.accelerate(_loc3_,_loc2_);
   }
   function setVelocityByRotation(velocity)
   {
      var _loc3_ = Math.sin(this._rotation * 0.017453292519943295) * velocity;
      var _loc2_ = Math.cos(this._rotation * 0.017453292519943295) * velocity * -1;
      this._velocity.x = _loc3_;
      this._velocity.y = _loc2_;
   }
   function accelerate(accelerationX, accelerationY)
   {
      if(Math.abs(this._velocity.x + accelerationX) < this._maxVelocity)
      {
         this._velocity.x += accelerationX;
      }
      if(Math.abs(this._velocity.y + accelerationY) < this._maxVelocity)
      {
         this._velocity.y += accelerationY;
      }
   }
   function set rotation(rotation)
   {
      this._rotation = rotation;
   }
   function get rotation()
   {
      return this._rotation;
   }
   function set acceleration(acceleration)
   {
      this._acceleration = acceleration;
   }
   function get acceleration()
   {
      return this._acceleration;
   }
   function set velocity(velocity)
   {
      this._velocity = velocity;
   }
   function get velocity()
   {
      return this._velocity;
   }
   function get velocityFactor()
   {
      return this._velocity.length / this._maxVelocity;
   }
   function set maxVelocity(maxVelocity)
   {
      this._maxVelocity = maxVelocity;
   }
   function get maxVelocity()
   {
      return this._maxVelocity;
   }
   function set minVelocity(minVelocity)
   {
      this._minVelocity = minVelocity;
   }
   function get minVelocity()
   {
      return this._minVelocity;
   }
   function set friction(friction)
   {
      this._friction = friction;
   }
   function get friction()
   {
      return this._friction;
   }
   function set rotationFriction(rotationFriction)
   {
      this._rotationFriction = rotationFriction;
   }
   function get rotationFriction()
   {
      return this._rotationFriction;
   }
   function set maxRotationVelocity(maxRotationVelocity)
   {
      this._maxRotationVelocity = maxRotationVelocity;
   }
   function get maxRotationVelocity()
   {
      return this._maxRotationVelocity;
   }
   function set minRotationVelocity(minRotationVelocity)
   {
      this._minRotationVelocity = minRotationVelocity;
   }
   function get minRotationVelocity()
   {
      return this._minRotationVelocity;
   }
   function set angleOffset(angleOffset)
   {
      this._angleOffset = angleOffset;
   }
   function get angleOffset()
   {
      return this._angleOffset;
   }
   function set rotationVelocity(rotationVelocity)
   {
      this._rotationVelocity = rotationVelocity;
   }
   function get rotationVelocity()
   {
      return this._rotationVelocity;
   }
   function set rotationAcceleration(rotationAcceleration)
   {
      this._rotationAcceleration = rotationAcceleration;
   }
   function get rotationAcceleration()
   {
      return this._rotationAcceleration;
   }
   function set rotationDeadZone(rotationDeadZone)
   {
      this._rotationDeadZone = rotationDeadZone;
   }
   function get rotationDeadZone()
   {
      return this._rotationDeadZone;
   }
   function get totalVelocity()
   {
      return this._velocity.length;
   }
   function get x()
   {
      return this._x;
   }
   function set x(x)
   {
      this._x = x;
   }
   function get y()
   {
      return this._y;
   }
   function set y(y)
   {
      this._y = y;
   }
}
