class Rail extends VelocityModifier
{
   var mAsset;
   var mEffect;
   var mFireCooldown;
   var mInitRotation;
   var mInitScale;
   var mNavPoints;
   var mPosition;
   var mPower;
   var mVelocity;
   var mPointIndex = 0;
   var mReverse = false;
   var mEngaged = false;
   var MIN_DISTANCE = 10;
   var mCurrentPoint = null;
   var mPointCounter = 0;
   var POINT_TIME = 10;
   var mBaseVelocity = 0;
   var mUpdatePlayer = true;
   var mCycle = false;
   var mAngle = 0;
   function Rail(asset, points, velocity, power, angle)
   {
      super(asset,power,new flash.geom.Point(0,0));
      trace("Rail :: new Rail :: " + arguments);
      this.mBaseVelocity = velocity;
      this.mNavPoints = points;
      this.mAngle = angle;
      this.mEffect = new flash.geom.Point();
      this.mEffect.x = Math.sin(this.mAngle * 3.141592653589793 / 180) * power;
      this.mEffect.y = Math.cos(this.mAngle * 3.141592653589793 / 180) * power * -1;
   }
   function checkPlayerHit()
   {
      super.active = super.checkPlayerHit();
      if(super.active && !this.mEngaged && this.mFireCooldown <= 0)
      {
         super.player.lock = true;
         super.player.asset._visible = false;
         super.player.position = this.mPosition;
         this.moveToNextPoint();
      }
      return Boolean(super.active);
   }
   function update()
   {
      super.update();
      var _loc3_;
      var _loc5_;
      var _loc4_;
      if(this.mEngaged)
      {
         if(this.mAsset.update)
         {
            this.mAsset.update();
         }
         if(this.mCurrentPoint == null)
         {
            this.mCurrentPoint = this.mNavPoints[this.mPointIndex];
            if(this.mPointIndex == this.mNavPoints.length - 1)
            {
               this.mReverse = true;
               this.mPointIndex = this.mNavPoints.length - 2;
               if(this.mAsset._rotation == 0)
               {
                  this.mAsset._xscale = - this.mInitScale;
                  if(this.mAsset.flip)
                  {
                     this.mAsset.flip._xscale = - this.mInitScale;
                  }
               }
               else
               {
                  this.mAsset._rotation = - this.mInitRotation;
               }
               _loc3_ = - this.mAngle;
            }
            else
            {
               this.mReverse = false;
               this.mPointIndex = 1;
               if(this.mAsset._rotation == 0)
               {
                  this.mAsset._xscale = this.mInitScale;
                  if(this.mAsset.flip)
                  {
                     this.mAsset.flip._xscale = this.mInitScale;
                  }
               }
               else
               {
                  this.mAsset._rotation = this.mInitRotation;
               }
               _loc3_ = - this.mAngle;
            }
            this.mEffect = new flash.geom.Point();
            this.mEffect.x = Math.sin(_loc3_ * 3.141592653589793 / 180) * this.mPower;
            this.mEffect.y = Math.cos(_loc3_ * 3.141592653589793 / 180) * this.mPower * -1;
            this.updateCurrentPoint();
         }
         _loc5_ = this.mCurrentPoint.x - this.mAsset._x;
         _loc4_ = this.mCurrentPoint.y - this.mAsset._y;
         if(Math.abs(_loc5_) < Math.abs(this.mVelocity.x))
         {
            this.mVelocity.x = 0;
            this.mAsset._x = this.mCurrentPoint.x;
         }
         if(Math.abs(_loc4_) < Math.abs(this.mVelocity.y))
         {
            this.mVelocity.y = 0;
            this.mAsset._y = this.mCurrentPoint.y;
         }
         if(this.mVelocity.x == 0 && this.mVelocity.y == 0)
         {
            if(this.mReverse)
            {
               if(this.mPointIndex - 1 <= -1)
               {
                  this.complete();
                  return undefined;
               }
               this.mPointIndex = this.mPointIndex - 1;
            }
            else
            {
               if(this.mPointIndex + 1 >= this.mNavPoints.length)
               {
                  this.complete();
                  return undefined;
               }
               this.mPointIndex = this.mPointIndex + 1;
            }
            this.updateCurrentPoint();
         }
         this.mAsset._x += this.mVelocity.x;
         this.mAsset._y += this.mVelocity.y;
         if(this.mUpdatePlayer)
         {
            this.updatePlayerPosition();
         }
      }
   }
   function moveToNextPoint()
   {
      this.mEngaged = true;
   }
   function updatePlayerPosition()
   {
      super.player.position = new flash.geom.Point(this.mAsset._x,this.mAsset._y);
      if(this.mPointCounter > this.POINT_TIME)
      {
         this.mPointCounter = 0;
         super.addPoints(true,1000);
      }
      else
      {
         this.mPointCounter = this.mPointCounter + 1;
      }
   }
   function updateCurrentPoint()
   {
      var _loc2_ = this.mCurrentPoint.clone();
      this.mCurrentPoint = this.mNavPoints[this.mPointIndex];
      var _loc3_;
      if(!_loc2_.equals(this.mCurrentPoint))
      {
         _loc3_ = flash.geom.Point.distance(_loc2_,this.mCurrentPoint);
         if(_loc3_ != 0)
         {
            this.mVelocity = new flash.geom.Point();
            this.mVelocity.x = (this.mCurrentPoint.x - _loc2_.x) / _loc3_ * this.mBaseVelocity;
            this.mVelocity.y = (this.mCurrentPoint.y - _loc2_.y) / _loc3_ * this.mBaseVelocity;
            trace("Rail :: mVelocity : " + this.mVelocity + " initPoint : " + _loc2_ + " distance : " + _loc3_ + " power : " + this.mPower + " mCurrentPoint : " + this.mCurrentPoint);
         }
      }
   }
   function complete()
   {
      this.updateCurrentPoint();
      this.mAsset._x = this.mCurrentPoint.x;
      this.mAsset._y = this.mCurrentPoint.y;
      this.mCurrentPoint = null;
      this.mEngaged = false;
      if(this.mUpdatePlayer)
      {
         super.player.position = this.mCurrentPoint;
         super.fire();
         super.player.asset._visible = true;
         super.player.lock = false;
      }
      if(this.mCycle)
      {
         this.moveToNextPoint();
      }
   }
   function set updatePlayer(doUpdate)
   {
      this.mUpdatePlayer = doUpdate;
   }
   function get updatePlayer()
   {
      return this.mUpdatePlayer;
   }
   function set cycle(doCycle)
   {
      this.mCycle = doCycle;
   }
   function get cycle()
   {
      return this.mCycle;
   }
}
