class MouseFollow
{
   var mClip;
   var mOffset;
   var mScope;
   var mTarget;
   var mVelocity;
   var mBuildVelocity = false;
   var mDistanceScale = false;
   var mXAxisLocked = false;
   var mYAxisLocked = false;
   var mScrollRate = 0.035;
   var ACCELERATION = 0.5;
   var MAX_VELOCITY = 10;
   var MIN_VELOCITY = 0.1;
   var DEAD_ZONE = 10;
   var FRICTION = 0.9;
   var SCALE_RADIUS = 300;
   function MouseFollow(scope, clip)
   {
      this.mScope = scope;
      this.mClip = clip;
      this.mVelocity = new flash.geom.Point(0,0);
      this.mOffset = new flash.geom.Point(0,0);
   }
   function destroy()
   {
      this.mScope = null;
      this.mClip = null;
      this.mVelocity = null;
   }
   function lockAxis(xAxis, yAxis)
   {
      this.mXAxisLocked = xAxis;
      this.mYAxisLocked = yAxis;
      if(xAxis)
      {
         this.mVelocity.x = 0;
      }
      if(yAxis)
      {
         this.mVelocity.y = 0;
      }
   }
   function setScrollRate(rate)
   {
      this.mScrollRate = rate;
   }
   function setAcceleration(acceleration)
   {
      this.ACCELERATION = acceleration;
   }
   function setScaleRadius(scale)
   {
      this.SCALE_RADIUS = scale;
   }
   function setMaxVelocity(max)
   {
      this.MAX_VELOCITY = max;
   }
   function setMinVelocity(min)
   {
      this.MIN_VELOCITY = min;
   }
   function setDeadZone(value)
   {
      this.DEAD_ZONE = value;
   }
   function setFriction(value)
   {
      this.FRICTION = value;
   }
   function buildVelocity(build)
   {
      if(build == undefined)
      {
         build = true;
      }
      this.mBuildVelocity = build;
   }
   function setTarget(target)
   {
      this.mTarget = target;
   }
   function update()
   {
      var _loc11_;
      var _loc10_;
      if(this.mTarget == null || this.mTarget == undefined)
      {
         _loc11_ = this.mScope._xmouse + this.mOffset.x;
         _loc10_ = this.mScope._ymouse + this.mOffset.y;
      }
      else
      {
         _loc11_ = this.mTarget._x + this.mOffset.x;
         _loc10_ = this.mTarget._y + this.mOffset.y;
      }
      var _loc3_ = _loc11_ - this.mClip._x;
      var _loc4_ = _loc10_ - this.mClip._y;
      if(Math.abs(_loc3_) <= this.DEAD_ZONE)
      {
         _loc3_ = 0;
      }
      if(Math.abs(_loc4_) <= this.DEAD_ZONE)
      {
         _loc4_ = 0;
      }
      var _loc9_;
      var _loc8_;
      var _loc2_;
      var _loc6_;
      var _loc5_;
      var _loc12_;
      var _loc13_;
      var _loc14_;
      var _loc7_;
      var _loc15_;
      var _loc16_;
      if(this.mBuildVelocity)
      {
         _loc9_ = this.ACCELERATION;
         _loc8_ = this.ACCELERATION;
         _loc2_ = this.MAX_VELOCITY;
         if(this.mDistanceScale)
         {
            _loc6_ = Math.abs(_loc3_) / this.SCALE_RADIUS;
            _loc5_ = Math.abs(_loc4_) / this.SCALE_RADIUS;
            if(_loc6_ > 1)
            {
               _loc6_ = 1;
            }
            if(_loc5_ > 1)
            {
               _loc5_ = 1;
            }
            _loc9_ = this.ACCELERATION * _loc6_;
            _loc8_ = this.ACCELERATION * _loc5_;
            if(!this.mXAxisLocked && !this.mYAxisLocked)
            {
               _loc12_ = new flash.geom.Point(this.mClip._x,this.mClip._y);
               _loc13_ = new flash.geom.Point(_loc11_,_loc10_);
               _loc14_ = flash.geom.Point.distance(_loc12_,_loc13_);
               _loc7_ = _loc14_ / this.SCALE_RADIUS;
               if(_loc7_ > 1)
               {
                  _loc7_ = 1;
               }
               _loc2_ = this.MAX_VELOCITY * _loc7_;
            }
            else if(this.mXAxisLocked)
            {
               _loc2_ = this.MAX_VELOCITY * _loc5_;
            }
            else if(this.mYAxisLocked)
            {
               _loc2_ = this.MAX_VELOCITY * _loc6_;
            }
         }
         if(_loc3_ > 0 && this.mVelocity.x + this.ACCELERATION <= _loc2_)
         {
            this.mVelocity.x += _loc9_;
         }
         else if(_loc3_ < 0 && this.mVelocity.x - this.ACCELERATION >= - _loc2_)
         {
            this.mVelocity.x -= _loc9_;
         }
         else if(_loc3_ == 0)
         {
            if(Math.abs(this.mVelocity.x) > this.MIN_VELOCITY)
            {
               this.mVelocity.x *= this.FRICTION;
            }
            else
            {
               this.mVelocity.x = 0;
            }
         }
         if(_loc4_ > 0 && this.mVelocity.y + this.ACCELERATION <= _loc2_)
         {
            this.mVelocity.y += _loc8_;
         }
         else if(_loc4_ < 0 && this.mVelocity.y - this.ACCELERATION >= - _loc2_)
         {
            this.mVelocity.y -= _loc8_;
         }
         else if(_loc4_ == 0)
         {
            if(Math.abs(this.mVelocity.y) > this.MIN_VELOCITY)
            {
               this.mVelocity.y *= this.FRICTION;
            }
            else
            {
               this.mVelocity.y = 0;
            }
         }
      }
      else
      {
         _loc15_ = _loc3_ * this.mScrollRate;
         _loc16_ = _loc4_ * this.mScrollRate;
         this.mVelocity.x = _loc15_;
         this.mVelocity.y = _loc16_;
      }
      if(!this.mXAxisLocked)
      {
         this.mClip._x += this.mVelocity.x;
      }
      if(!this.mYAxisLocked)
      {
         this.mClip._y += this.mVelocity.y;
      }
   }
   function getVelocity()
   {
      return this.mVelocity;
   }
   function setOffset(x, y)
   {
      if(x == undefined)
      {
         x = 0;
      }
      if(y == undefined)
      {
         y = 0;
      }
      this.mOffset = new flash.geom.Point(x,y);
   }
}
