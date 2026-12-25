class GameTimer
{
   var dispatchEvent;
   var mClip;
   var mCurrent;
   var mEnd;
   var mPrecision;
   var mScope;
   var mStart;
   var mTimeDisplay;
   var mTimePassed;
   var mTimerInt;
   var mTotalTime;
   var mTimerStarted = false;
   var mHideLeadingZeros = false;
   var mFrameUpdates = true;
   var mFramesPerSecond = 31;
   var mFrameCounter = 0;
   var SEPERATOR = ":";
   function GameTimer(scope, clip, timeDisplay, precision, start, end, hideLeadingZeros)
   {
      this.mScope = scope;
      this.mClip = clip;
      this.mTimeDisplay = timeDisplay;
      this.mPrecision = precision;
      this.mStart = start;
      this.mEnd = end;
      this.mHideLeadingZeros = hideLeadingZeros;
      this.mTotalTime = Math.abs(this.mEnd - this.mStart);
      if(this.mStart > this.mEnd)
      {
         this.mTimeDisplay.text = this.convertToPrecision(this.mStart);
      }
      else
      {
         this.mTimeDisplay.text = this.convertToPrecision(this.mEnd);
      }
      mx.events.EventDispatcher.initialize(this);
   }
   function update()
   {
      var _loc2_;
      var _loc3_;
      if(this.mTimerStarted)
      {
         if(this.mScope.pausedGame)
         {
            trace("PAUSED");
            this.mCurrent = getTimer();
            return undefined;
         }
         _loc2_ = this.mTimePassed;
         if(this.mFramesPerSecond != 0 && this.mFrameUpdates)
         {
            if(this.mFrameCounter != this.mFramesPerSecond)
            {
               this.mFrameCounter = this.mFrameCounter + 1;
               return undefined;
            }
            this.mFrameCounter = 0;
            this.mTimePassed += 1000;
         }
         else
         {
            _loc3_ = getTimer() - this.mCurrent;
            this.mCurrent = getTimer();
            this.mTimePassed += _loc3_;
         }
         _loc2_ = this.mTimePassed;
         if(this.mStart > this.mEnd)
         {
            _loc2_ = this.mStart - this.mTimePassed;
         }
         if(this.mTimePassed >= this.mTotalTime)
         {
            this.dispatchEvent({type:"TimesUp",target:this});
            this.stopTimer();
            _loc2_ = this.mEnd;
         }
         this.mTimeDisplay.text = this.convertToPrecision(_loc2_);
      }
   }
   function getRemainingTime()
   {
      var _loc2_ = Math.floor((this.mStart - this.mTimePassed) / 1000);
      return _loc2_;
   }
   function useFrameUpdates(frameUpdates, framesPerSecond)
   {
      if(framesPerSecond != undefined)
      {
         this.mFramesPerSecond = framesPerSecond;
      }
      if(frameUpdates == undefined)
      {
         frameUpdates = true;
      }
      this.mFrameUpdates = frameUpdates;
   }
   function startTimer(resume)
   {
      if(!resume || this.mTimePassed == undefined)
      {
         this.resetTimer();
      }
      this.mTimerStarted = true;
      this.mCurrent = getTimer();
      var _loc3_;
      if(this.mFrameUpdates)
      {
         this.mClip.onEnterFrame = mx.utils.Delegate.create(this,this.update);
      }
      else
      {
         _loc3_ = 1;
         this.mTimerInt = _global.setInterval(mx.utils.Delegate.create(this,this.update),_loc3_);
      }
      this.update();
   }
   function stopTimer()
   {
      if(this.mFrameUpdates)
      {
         this.mClip.onEnterFrame = null;
      }
      else
      {
         _global.clearInterval(this.mTimerInt);
      }
      this.mTimerStarted = false;
   }
   function resumeTimer()
   {
      this.startTimer(true);
   }
   function resetTimer()
   {
      this.mFrameCounter = 0;
      this.mTimeDisplay.text = this.convertToPrecision(this.mStart);
      this.mTimePassed = 0;
   }
   function convertToPrecision(mSecs)
   {
      var _loc9_ = mSecs % 1000;
      var _loc7_ = Math.floor(mSecs / 1000);
      var _loc8_ = Math.floor(_loc7_ / 60);
      _loc9_ %= 1000;
      _loc7_ %= 60;
      _loc8_ %= 60;
      var _loc2_ = String(_loc9_);
      var _loc3_ = String(_loc7_);
      var _loc4_ = String(_loc8_);
      var _loc5_;
      if(_loc2_.length < 3)
      {
         _loc2_ = "0" + _loc2_;
         if(_loc2_.length < 3)
         {
            _loc2_ = "0" + _loc2_;
         }
      }
      if(_loc3_.length < 2 && (!this.mHideLeadingZeros || this.mHideLeadingZeros && mSecs >= 60000))
      {
         _loc3_ = "0" + _loc3_;
      }
      if(_loc4_.length < 2 && (!this.mHideLeadingZeros || this.mHideLeadingZeros && mSecs >= 3600000))
      {
         _loc4_ = "0" + _loc4_;
      }
      if(this.mPrecision < 1000)
      {
         if(this.mHideLeadingZeros)
         {
            if(mSecs < 1000)
            {
               _loc5_ = this.SEPERATOR + _loc2_;
            }
            else if(mSecs < 60000)
            {
               _loc5_ = _loc3_ + this.SEPERATOR + _loc2_;
            }
         }
         else
         {
            _loc5_ = _loc4_ + this.SEPERATOR + _loc3_ + this.SEPERATOR + _loc2_;
         }
      }
      else if(this.mPrecision < 60000)
      {
         if(this.mHideLeadingZeros && mSecs < 60000)
         {
            _loc5_ = this.SEPERATOR + _loc3_;
         }
         else
         {
            _loc5_ = _loc4_ + this.SEPERATOR + _loc3_;
         }
      }
      else
      {
         _loc5_ = _loc4_;
      }
      return _loc5_;
   }
}
