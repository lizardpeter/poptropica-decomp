class FrameTimer
{
   var dispatchEvent;
   var mClip;
   var mCurrentQueuedEvent;
   var mEvents;
   var mLastID;
   var mQueuedEventTime;
   var mQueuedEvents;
   var mScope;
   var mTimerStarted;
   var mUpdateQueuedEvents = false;
   var FPS = 31;
   var UPDATE_RATE = 1;
   function FrameTimer(scope, fps, manualUpdate)
   {
      var _loc2_;
      if(scope == undefined && !manualUpdate)
      {
         _loc2_ = _level0.getNextHighestDepth();
         this.mClip = _level0.createEmptyMovieClip("frameTimerEnterFrame" + _loc2_,_loc2_);
      }
      else
      {
         this.mScope = scope;
         _loc2_ = scope.getNextHighestDepth();
         this.mClip = scope.createEmptyMovieClip("frameTimerEnterFrame" + _loc2_,_loc2_);
      }
      this.mEvents = new Array();
      this.mQueuedEvents = new Array();
      this.mLastID = 0;
      this.mTimerStarted = false;
      if(fps != undefined)
      {
         this.FPS = fps;
      }
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this.stopTimer();
      this.stopQueuedEvents();
      this.mClip.removeMovieClip();
      this.mScope = null;
      this.mClip = null;
      this.mEvents = new Array();
      this.mQueuedEvents = new Array();
      this.mLastID = 0;
   }
   function setTimer(time, event)
   {
      this.mEvents.push({total:time * this.FPS,time:0,event:event,id:this.mLastID++});
      this.mTimerStarted = true;
      if(!this.mClip.onEnterFrame)
      {
         this.mClip.onEnterFrame = Delegate.create(this,this.update);
      }
      return this.mLastID;
   }
   function clearTimer(id, queuedEvent)
   {
      var _loc4_;
      var _loc3_ = this.mEvents;
      if(queuedEvent)
      {
         _loc3_ = this.mQueuedEvents;
      }
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_];
         if(id == _loc4_.id)
         {
            _loc4_ = null;
            _loc3_.splice(_loc2_,1);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function queue(time, event, args, scope)
   {
      this.mQueuedEvents.push({total:time * this.FPS,event:event,args:args,id:this.mLastID++,scope:scope});
      return this.mLastID;
   }
   function startQueuedEvents()
   {
      if(!this.mClip.onEnterFrame)
      {
         this.mUpdateQueuedEvents = true;
         this.mQueuedEventTime = 0;
         this.mQueuedEvents.sortOn("total",Array.NUMERIC);
         this.mCurrentQueuedEvent = this.mQueuedEvents.shift();
         this.mClip.onEnterFrame = Delegate.create(this,this.update);
      }
   }
   function stopQueuedEvents()
   {
      if(!this.mTimerStarted)
      {
         this.mClip.onEnterFrame = null;
      }
      this.mUpdateQueuedEvents = false;
      this.mQueuedEventTime = 0;
   }
   function stopTimer()
   {
      if(!this.mUpdateQueuedEvents)
      {
         this.mClip.onEnterFrame = null;
      }
      this.mTimerStarted = false;
   }
   function updateEvents()
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.mEvents.length)
      {
         _loc3_ = this.mEvents[_loc2_];
         if(_loc3_.time >= _loc3_.total)
         {
            _loc3_.time = 0;
            this.doEvent(_loc3_);
            this.mEvents.splice(_loc2_,1);
            _loc2_ = _loc2_ - 1;
         }
         else
         {
            _loc3_.time += this.UPDATE_RATE;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateQueuedEvents()
   {
      var _loc2_;
      if(this.mQueuedEventTime >= this.mCurrentQueuedEvent.total)
      {
         this.doEvent(this.mCurrentQueuedEvent);
         if(this.mQueuedEvents.length > 0 || this.mQueuedEvents == undefined)
         {
            _loc2_ = this.mQueuedEvents.shift();
            this.mCurrentQueuedEvent = _loc2_;
         }
         else
         {
            this.stopQueuedEvents();
            this.dispatchEvent({type:"AllQueuedEventsComplete"});
         }
      }
      this.mQueuedEventTime += this.UPDATE_RATE;
   }
   function update()
   {
      if(this.mTimerStarted)
      {
         if(this.mEvents.length == 0 || this.mEvents == undefined)
         {
            this.stopTimer();
            this.dispatchEvent({type:"AllEventsComplete"});
         }
         else
         {
            this.updateEvents();
         }
      }
      if(this.mUpdateQueuedEvents)
      {
         this.updateQueuedEvents();
      }
   }
   function doEvent(event)
   {
      event.event();
   }
}
