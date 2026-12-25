class FrameTimer
{
   static var dispatchEvent;
   static var mClip;
   static var mCurrentQueuedEvent;
   static var mEvents;
   static var mLastID;
   static var mQueuedEventTime;
   static var mQueuedEvents;
   static var mScope;
   static var mTimerStarted;
   static var mUpdateQueuedEvents = false;
   static var FPS = 31;
   static var UPDATE_RATE = 1;
   function FrameTimer()
   {
   }
   static function init(scope, clip, fps)
   {
      mScope = scope;
      mClip = clip;
      if(mClip == undefined)
      {
         mClip = MovieClip(mScope).createEmptyMovieClip("frameTimerEnterFrame",MovieClip(mScope).getNextHighestDepth());
      }
      mEvents = new Array();
      mQueuedEvents = new Array();
      mLastID = 0;
      mTimerStarted = false;
      if(fps != undefined)
      {
         FPS = fps;
      }
      mx.events.EventDispatcher.initialize(FrameTimer);
   }
   static function destroy()
   {
      stopTimer();
      stopQueuedEvents();
      mScope = null;
      mClip = null;
      mEvents = new Array();
      mQueuedEvents = new Array();
      mLastID = 0;
   }
   static function setTimer(time, event, args, scope)
   {
      mEvents.push({total:time * FPS,time:0,event:event,args:args,id:mLastID++,scope:scope});
      mTimerStarted = true;
      if(!mClip.onEnterFrame)
      {
         mClip.onEnterFrame = mx.utils.Delegate.create(FrameTimer,update);
      }
      return mLastID;
   }
   static function clearTimer(id, queuedEvent)
   {
      var _loc3_;
      var _loc2_ = mEvents;
      if(queuedEvent)
      {
         _loc2_ = mQueuedEvents;
      }
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         _loc3_ = _loc2_[_loc1_];
         if(id == _loc3_.id)
         {
            _loc3_ = null;
            _loc2_.splice(_loc1_,1);
            return undefined;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   static function queue(time, event, args, scope)
   {
      mQueuedEvents.push({total:time * FPS,event:event,args:args,id:mLastID++,scope:scope});
      return mLastID;
   }
   static function startQueuedEvents()
   {
      if(!mClip.onEnterFrame)
      {
         mUpdateQueuedEvents = true;
         mQueuedEventTime = 0;
         mQueuedEvents.sortOn("total",Array.NUMERIC);
         mCurrentQueuedEvent = mQueuedEvents.shift();
         mClip.onEnterFrame = mx.utils.Delegate.create(FrameTimer,update);
      }
   }
   static function stopQueuedEvents()
   {
      if(!mTimerStarted)
      {
         mClip.onEnterFrame = null;
      }
      mUpdateQueuedEvents = false;
      mQueuedEventTime = 0;
   }
   static function stopTimer()
   {
      if(!mUpdateQueuedEvents)
      {
         mClip.onEnterFrame = null;
      }
      mTimerStarted = false;
   }
   static function updateEvents()
   {
      var _loc1_;
      var _loc2_ = 0;
      while(_loc2_ < mEvents.length)
      {
         _loc1_ = mEvents[_loc2_];
         if(_loc1_.time >= _loc1_.total)
         {
            _loc1_.time = 0;
            doEvent(_loc1_);
         }
         else
         {
            _loc1_.time += UPDATE_RATE;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function updateQueuedEvents()
   {
      var _loc1_;
      if(mQueuedEventTime >= mCurrentQueuedEvent.total)
      {
         doEvent(mCurrentQueuedEvent,true);
         if(mQueuedEvents.length > 0)
         {
            _loc1_ = mQueuedEvents.shift();
            mCurrentQueuedEvent = _loc1_;
         }
         else
         {
            stopQueuedEvents();
            dispatchEvent({type:"AllQueuedEventsComplete"});
         }
      }
      mQueuedEventTime += UPDATE_RATE;
   }
   static function update()
   {
      if(mTimerStarted)
      {
         if(mEvents.length == 0)
         {
            stopTimer();
            dispatchEvent({type:"AllEventsComplete"});
         }
         else
         {
            updateEvents();
         }
      }
      if(mUpdateQueuedEvents)
      {
         updateQueuedEvents();
      }
   }
   static function doEvent(event, queuedEvent)
   {
      var _loc3_ = event.event;
      var _loc2_ = mScope;
      if(event.scope != undefined)
      {
         _loc2_ = event.scope;
      }
      _loc3_.apply(_loc2_,event.args);
      if(!queuedEvent)
      {
         clearTimer(event.id);
      }
   }
}
