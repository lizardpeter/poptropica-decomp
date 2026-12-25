class jeep.mapElement.Goat extends shared.mapElement.MapElement
{
   var mAsset;
   var mContainer;
   var mGridPosition;
   var mPosition;
   var mRotate;
   var mScope;
   var mStateFrames;
   var mTarget;
   var ROTATE_RATE = 2;
   var STATE_IDLE = 0;
   var STATE_FEED = 1;
   var STATE_BLEET = 2;
   var STATE_RUN = 3;
   var mScale = 100;
   var mStateTimer = 0;
   var mLock = false;
   var mAvoidTarget = null;
   var mState = jeep.mapElement.Goat.prototype.STATE_IDLE;
   var mTotalVelocity = 0;
   var mAutoPilot = false;
   function Goat(scope, position, asset)
   {
      super(scope,position,asset);
      this.mStateFrames = ["idle","feed","bleet","run"];
      this.mScale = utils.Utils.getRandomNumber(80,120,Math.floor);
      mx.events.EventDispatcher.initialize(this);
   }
   function display(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc3_ = super.display(scope);
      _loc3_._xscale = _loc3_._yscale = this.mScale;
      _loc3_._rotation = utils.Utils.getRandomNumber(-180,180);
      return _loc3_;
   }
   function getType()
   {
      return this.mAsset;
   }
   function hide()
   {
      this.mPosition = super.getPosition();
      super.hide();
   }
   function setAvoidTarget(target)
   {
      this.mAvoidTarget = target;
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this.mLock = lockNow;
      this.mTotalVelocity = 0;
   }
   function update()
   {
      var _loc3_;
      var _loc4_;
      var _loc2_;
      if(!this.mLock)
      {
         if(this.mAutoPilot)
         {
            this.mAvoidTarget = null;
            _loc3_ = this.mTarget.x - this.mContainer._x;
            _loc4_ = this.mTarget.y - this.mContainer._y;
            _loc2_ = 2;
            this.mRotate.update();
            if(Math.abs(_loc3_) < _loc2_ && Math.abs(_loc4_) < _loc2_)
            {
               this.mTotalVelocity = 0;
               this.mAutoPilot = false;
               this.mContainer._x = this.mTarget.x;
               this.mContainer._y = this.mTarget.y;
               this.lock();
               this.mState = this.STATE_IDLE;
               this.mContainer.gotoAndStop(this.mStateFrames[this.STATE_IDLE]);
            }
            else
            {
               if(_loc3_ > _loc2_)
               {
                  this.mContainer._x += _loc2_;
               }
               else if(_loc3_ < - _loc2_)
               {
                  this.mContainer._x -= _loc2_;
               }
               if(_loc4_ > _loc2_)
               {
                  this.mContainer._y += _loc2_;
               }
               else if(_loc4_ < - _loc2_)
               {
                  this.mContainer._y -= _loc2_;
               }
            }
         }
         else if(this.mAvoidTarget != null)
         {
            this.avoidTarget();
         }
      }
      this.updateState();
   }
   function moveToTarget(target)
   {
      this.mAutoPilot = true;
      this.mTarget = target;
      if(this.mRotate == null)
      {
         this.mRotate = new shared.MouseRotate(this.mScope,this.mContainer,this.ROTATE_RATE);
      }
      this.mRotate.setRotationTargetPosition(target);
   }
   function avoidTarget()
   {
      var _loc12_ = 250;
      var _loc8_ = 1.5;
      var _loc9_ = 12;
      var _loc3_ = 0.94;
      var _loc6_;
      var _loc11_ = 0;
      var _loc10_ = 0;
      var _loc7_;
      this.mTotalVelocity = 0;
      var _loc5_ = this.mAvoidTarget._x - this.mContainer._x;
      var _loc4_ = this.mAvoidTarget._y - this.mContainer._y;
      _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
      var _loc13_;
      var _loc2_;
      if(_loc6_ < _loc12_)
      {
         if(_loc8_ && _loc6_)
         {
            this.mTotalVelocity = Math.min(_loc9_,_loc8_ * _loc12_ / _loc6_);
         }
         else
         {
            this.mTotalVelocity = _loc9_;
         }
         if(_loc3_)
         {
            this.mTotalVelocity *= _loc3_;
         }
         _loc7_ = Math.atan2(_loc4_,_loc5_);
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
   function getLastGridPosition()
   {
      return this.mGridPosition;
   }
   function setGridPosition(position)
   {
      this.mGridPosition = position;
   }
   function updateState()
   {
      var _loc2_;
      if(this.mLock)
      {
         this.mTotalVelocity = 0;
      }
      if(Math.abs(this.mTotalVelocity) > 1.6)
      {
         _loc2_ = this.STATE_RUN;
      }
      else if(this.mState == this.STATE_RUN || this.mStateTimer <= 0)
      {
         this.mStateTimer = utils.Utils.getRandomNumber(31,100,Math.floor);
         _loc2_ = utils.Utils.pickRandomNumber([0,1,2]);
      }
      else
      {
         this.mStateTimer = this.mStateTimer - 1;
      }
      if(_loc2_ != this.mState)
      {
         this.mState = _loc2_;
         this.mContainer.gotoAndStop(this.mStateFrames[this.mState]);
      }
   }
}
