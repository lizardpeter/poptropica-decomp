class Wheel
{
   var dispatchEvent;
   var mAcceleration;
   var mClip;
   var mID;
   var mMaxVelocity;
   var mPosition;
   var mScale;
   var mScope;
   var mSegmentSize;
   var mSegments;
   var mSymbol;
   var mVelocity = 0;
   var mLocked = false;
   var mSpinning = false;
   var mStopped = true;
   function Wheel(scope, position, symbol, scale, maxVelocity, acceleration, segments)
   {
      this.mScope = scope;
      this.mPosition = position;
      this.mSymbol = symbol;
      this.mScale = scale;
      this.mMaxVelocity = maxVelocity;
      this.mAcceleration = acceleration;
      this.mSegments = segments;
      this.mSegmentSize = 360 / this.mSegments;
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      this.create();
   }
   function spin()
   {
      this.mSpinning = true;
      this.mStopped = false;
   }
   function halt()
   {
      this.mSpinning = false;
   }
   function reset()
   {
      this.mSpinning = false;
      this.mStopped = true;
      this.mClip._rotation = 0;
      this.mLocked = false;
   }
   function update()
   {
      if(this.mStopped)
      {
         return undefined;
      }
      if(this.mSpinning)
      {
         if(this.mVelocity + this.mAcceleration <= this.mMaxVelocity)
         {
            this.mVelocity += this.mAcceleration;
         }
         else
         {
            this.mVelocity = this.mMaxVelocity;
         }
      }
      else if(this.mVelocity - this.mAcceleration >= 0)
      {
         this.mVelocity -= this.mAcceleration;
      }
      else
      {
         this.mVelocity = 0;
         this.mStopped = true;
         this.spinComplete();
      }
      if(this.mVelocity > 0)
      {
         this.mClip._rotation += this.mVelocity;
      }
   }
   function getPosition()
   {
      return this.mPosition;
   }
   function setPosition(position)
   {
      this.mPosition = position;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function getClip()
   {
      return this.mClip;
   }
   function isLocked()
   {
      return this.mLocked;
   }
   function isSpinning()
   {
      return this.mSpinning;
   }
   function lock()
   {
      this.mLocked = true;
   }
   function unlock()
   {
      this.mLocked = false;
   }
   function create()
   {
      this.mClip = this.mScope[this.mSymbol];
      this.mClip.onPress = Delegate.create(this,this.clickEvent);
      this.mClip.onRollOver = Delegate.create(this,this.rollOverEvent);
      this.mClip.onRollOut = Delegate.create(this,this.rollOutEvent);
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function changeColor(color, time)
   {
      if(time == undefined)
      {
         time = 0.5;
      }
      var _loc2_ = {_color:color,time:time,transition:"linear"};
      caurina.transitions.Tweener.addTween(this.mClip,_loc2_);
   }
   function getSegment()
   {
      var _loc2_ = this.mClip._rotation;
      _loc2_ += this.mSegmentSize * 0.5;
      if(_loc2_ < 0)
      {
         _loc2_ += 360;
      }
      return Math.floor(_loc2_ / this.mSegmentSize) + 1;
   }
   function clickEvent()
   {
      this.dispatchEvent({type:"WheelClicked",target:this});
   }
   function rollOverEvent()
   {
      if(this.mSpinning)
      {
         SpinLock.setHand();
      }
   }
   function rollOutEvent()
   {
      SpinLock.setArrow();
   }
   function spinComplete()
   {
      this.dispatchEvent({type:"WheelStopped",target:this});
   }
}
