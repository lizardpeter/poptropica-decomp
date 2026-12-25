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
   var mStartPending = false;
   var mWaitOnExternalAsset = false;
   var mTotalZerosToAdd = null;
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
      if(this.mTimeDisplay != undefined)
      {
         this.setInitDisplay();
      }
      mx.events.EventDispatcher.initialize(this);
   }
   function loadTimerAsset(asset, x, y, autosize, padding)
   {
      this.mWaitOnExternalAsset = true;
      var _loc3_ = new MovieClipLoader();
      var _loc2_ = new Object();
      _loc2_.onLoadInit = Delegate.create(this,this.timerAssetLoaded,x,y,autosize,padding);
      _loc2_.onLoadError = Delegate.create(this,this.timerAssetLoadError);
      _loc3_.addListener(_loc2_);
      _loc3_.loadClip(asset,this.mClip);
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
         this.mTimeDisplay.text = this.convertToPrecision(_loc2_);
         if(this.mTimePassed >= this.mTotalTime)
         {
            this.dispatchEvent({type:"TimesUp",target:this});
            this.stopTimer();
            _loc2_ = this.mEnd;
         }
      }
   }
   function getRemainingTime()
   {
      var _loc2_ = Math.floor(this.mStart - this.mTimePassed);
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
   function addTime(time)
   {
      var _loc2_ = this.mTimePassed - time;
      if(_loc2_ > 0)
      {
         this.mTimePassed = _loc2_;
      }
      else
      {
         this.mTimePassed = 0;
      }
   }
   function startTimer(resume, start, end)
   {
      if(start != undefined)
      {
         this.mStart = start;
      }
      if(end != undefined)
      {
         this.mEnd = end;
      }
      this.mTotalTime = Math.abs(this.mEnd - this.mStart);
      if(this.mWaitOnExternalAsset)
      {
         this.mStartPending = true;
         return undefined;
      }
      var _loc3_;
      if(utils.Utils.isNull(this.mTotalZerosToAdd))
      {
         _loc3_ = Math.abs(this.mStart - this.mEnd);
         if(_loc3_ >= 216000000)
         {
            this.mTotalZerosToAdd = "day";
         }
         else if(_loc3_ >= 3600000)
         {
            this.mTotalZerosToAdd = "hour";
         }
         else if(_loc3_ >= 60000)
         {
            this.mTotalZerosToAdd = "minute";
         }
         else
         {
            this.mTotalZerosToAdd = "second";
         }
      }
      if(!resume || this.mTimePassed == undefined)
      {
         this.resetTimer();
      }
      this.mTimerStarted = true;
      this.mCurrent = getTimer();
      var _loc4_;
      if(this.mFrameUpdates)
      {
         this.mClip.onEnterFrame = Delegate.create(this,this.update);
      }
      else
      {
         _loc4_ = 1;
         this.mTimerInt = _global.setInterval(Delegate.create(this,this.update),_loc4_);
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
   function set seperator(newSeperator)
   {
      this.SEPERATOR = newSeperator;
   }
   function set range(range)
   {
      this.mTotalZerosToAdd = range;
   }
   function setInitDisplay()
   {
      if(this.mStart > this.mEnd)
      {
         this.mTimeDisplay.text = this.convertToPrecision(this.mStart);
      }
      else
      {
         this.mTimeDisplay.text = this.convertToPrecision(this.mEnd);
      }
   }
   function timerAssetLoaded(clip, x, y, autosize, padding)
   {
      this.mWaitOnExternalAsset = false;
      clip._x = x;
      clip._y = y;
      this.mTimeDisplay = clip[this.mTimeDisplay];
      if(this.mStartPending)
      {
         this.setInitDisplay();
         this.startTimer();
      }
      if(autosize)
      {
         if(padding == undefined)
         {
            padding = 0;
         }
         this.mTimeDisplay.autoSize = true;
         clip.back._width = this.mTimeDisplay.textWidth + padding;
         this.mTimeDisplay._x = clip.back._x - this.mTimeDisplay._width * 0.5;
      }
   }
   function timerAssetLoadError(clip)
   {
      trace("GameTimer :: external asset load error.");
   }
   function convertToPrecision(mSecs)
   {
      var _loc12_ = mSecs % 1000;
      var _loc9_ = Math.floor(mSecs / 1000);
      var _loc10_ = Math.floor(_loc9_ / 60);
      var _loc11_ = Math.floor(_loc10_ / 60);
      var _loc13_ = Math.floor(_loc11_ / 24);
      _loc12_ %= 1000;
      _loc9_ %= 60;
      _loc10_ %= 60;
      _loc11_ %= 24;
      var _loc4_ = String(_loc12_);
      var _loc2_ = String(_loc9_);
      var _loc5_ = String(_loc10_);
      var _loc7_ = String(_loc11_);
      var _loc8_ = String(_loc13_);
      var _loc3_;
      if(_loc4_.length < 3)
      {
         _loc4_ = "0" + _loc4_;
         if(_loc4_.length < 3)
         {
            _loc4_ = "0" + _loc4_;
         }
      }
      if(_loc2_.length < 2 && (!this.mHideLeadingZeros || this.mHideLeadingZeros && mSecs >= 60000))
      {
         _loc2_ = "0" + _loc2_;
      }
      if(_loc5_.length < 2 && (!this.mHideLeadingZeros || this.mHideLeadingZeros && mSecs >= 3600000))
      {
         _loc5_ = "0" + _loc5_;
      }
      if(_loc7_.length < 2 && (!this.mHideLeadingZeros || this.mHideLeadingZeros && mSecs >= 216000000))
      {
         _loc7_ = "0" + _loc7_;
      }
      if(_loc8_.length < 2 && (!this.mHideLeadingZeros || this.mHideLeadingZeros && mSecs >= 5184000000))
      {
         _loc8_ = "0" + _loc8_;
      }
      if(this.mPrecision < 1000)
      {
         if(this.mHideLeadingZeros)
         {
            if(mSecs < 1000)
            {
               _loc3_ = this.SEPERATOR + _loc4_;
            }
            else if(mSecs < 60000)
            {
               _loc3_ = _loc2_ + this.SEPERATOR + _loc4_;
            }
         }
         else
         {
            _loc3_ = _loc5_ + this.SEPERATOR + _loc2_ + this.SEPERATOR + _loc4_;
         }
      }
      else if(this.mPrecision < 60000)
      {
         if(this.mHideLeadingZeros && mSecs < 60000)
         {
            _loc3_ = this.SEPERATOR + _loc2_;
         }
         else if(this.mTotalZerosToAdd == "minute")
         {
            _loc3_ = _loc5_ + this.SEPERATOR + _loc2_;
         }
         else if(this.mTotalZerosToAdd == "hour")
         {
            _loc3_ = _loc7_ + this.SEPERATOR + _loc5_ + this.SEPERATOR + _loc2_;
         }
         else if(this.mTotalZerosToAdd == "day")
         {
            _loc3_ = _loc8_ + this.SEPERATOR + _loc7_ + this.SEPERATOR + _loc5_ + this.SEPERATOR + _loc2_;
         }
         else
         {
            _loc3_ = this.SEPERATOR + _loc2_;
         }
      }
      else
      {
         _loc3_ = _loc5_;
      }
      return _loc3_;
   }
}
