class MouseRotate
{
   var mClip;
   var mRate;
   var mRotationTarget;
   var mScope;
   var mRotationTargetPosition = null;
   var mTurnDirection = 0;
   var ANGLE_OFFSET = 90;
   function MouseRotate(scope, element, rate)
   {
      this.mScope = scope;
      this.mClip = element;
      if(rate == undefined)
      {
         this.mRate = 1;
      }
      else
      {
         this.mRate = rate;
      }
   }
   function start()
   {
      this.mScope.onMouseMove = Delegate.create(this,this.update);
   }
   function halt()
   {
      this.mScope.onMouseMove = null;
   }
   function setRotationTarget(target)
   {
      this.mRotationTarget = target;
      this.mRotationTargetPosition = null;
   }
   function setRotationTargetPosition(position)
   {
      this.mRotationTargetPosition = position;
      this.mRotationTarget = null;
   }
   function setRotationRate(rate)
   {
      this.mRate = rate;
   }
   function getAngleFromTarget()
   {
      var _loc2_ = Math.atan2(this.mScope._ymouse - this.mClip._y,this.mScope._xmouse - this.mClip._x);
      if(this.mRotationTargetPosition != null)
      {
         _loc2_ = Math.atan2(this.mRotationTargetPosition.y - this.mClip._y,this.mRotationTargetPosition.x - this.mClip._x);
      }
      else if(this.mRotationTarget != null)
      {
         _loc2_ = Math.atan2(this.mRotationTarget._y - this.mClip._y,this.mRotationTarget._x - this.mClip._x);
      }
      var _loc3_ = Math.round(_loc2_ * 180 / 3.141592653589793);
      return _loc3_;
   }
   function getAngleDelta()
   {
      var _loc3_ = this.getAngleFromTarget();
      var _loc2_ = this.mClip._rotation - (_loc3_ + this.ANGLE_OFFSET);
      return _loc2_;
   }
   function getTurnDirection()
   {
      return this.mTurnDirection;
   }
   function getRotationTargetPosition()
   {
      return this.mRotationTargetPosition;
   }
   function updateToTargetRotation()
   {
      this.mClip._rotation = this.getAngleFromTarget() + this.ANGLE_OFFSET;
   }
   function update()
   {
      var _loc2_ = this.getAngleDelta();
      this.mTurnDirection = 0;
      if(_loc2_ < -180)
      {
         this.mClip._rotation += 360;
         _loc2_ += 360;
      }
      else if(_loc2_ >= 180)
      {
         this.mClip._rotation -= 360;
         _loc2_ -= 360;
      }
      if(this.mRate > 0)
      {
         if(Math.abs(_loc2_) > this.mRate)
         {
            if(_loc2_ > 0)
            {
               this.mClip._rotation -= this.mRate;
               this.mTurnDirection = -1;
            }
            else
            {
               this.mClip._rotation += this.mRate;
               this.mTurnDirection = 1;
            }
         }
      }
      else if(180 - Math.abs(_loc2_) > - this.mRate)
      {
         if(_loc2_ > 0)
         {
            this.mClip._rotation -= this.mRate;
            this.mTurnDirection = -1;
         }
         else
         {
            this.mClip._rotation += this.mRate;
            this.mTurnDirection = 1;
         }
      }
      return _loc2_;
   }
}
