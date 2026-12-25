class FrameTimer
{
   static var mUpdateQueuedEvents = false;
   static var FPS = 31;
   static var UPDATE_RATE = 1;
   function FrameTimer()
   {
   }
   static function init(scope, clip, fps) /*: 4 3 2 1 */
   {
      FrameTimer.mScope = scope;
      FrameTimer.mClip = clip;
      if(FrameTimer.mClip == undefined)
      {
         FrameTimer.mClip = <MovieClip>(FrameTimer.mScope).createEmptyMovieClip("frameTimerEnterFrame", <MovieClip>(FrameTimer.mScope).getNextHighestDepth());
      }
      FrameTimer.mEvents = new Array();
      FrameTimer.mQueuedEvents = new Array();
      FrameTimer.mLastID = 0;
      FrameTimer.mTimerStarted = false;
      if(fps != undefined)
      {
         FrameTimer.FPS = fps;
      }
      mx.events.EventDispatcher.initialize(FrameTimer);
   }
   static function destroy()
   {
      FrameTimer.stopTimer();
      FrameTimer.stopQueuedEvents();
      FrameTimer.mScope = null;
      FrameTimer.mClip = null;
      FrameTimer.mEvents = new Array();
      FrameTimer.mQueuedEvents = new Array();
      FrameTimer.mLastID = 0;
   }
   static function setTimer(time, event, args, scope) /*: 7 1 3 5 6 */
   {
      FrameTimer.mEvents.push({total: time * FrameTimer.FPS, time: 0, event: event, args: args, id: FrameTimer.mLastID++, scope: scope});
      FrameTimer.mTimerStarted = true;
      if(!FrameTimer.mClip.onEnterFrame)
      {
         FrameTimer.mClip.onEnterFrame = mx.utils.Delegate.create(FrameTimer, FrameTimer.update);
      }
      return FrameTimer.mLastID;
   }
   static function clearTimer(id, queuedEvent)
   {
      var _loc3_ = undefined;
      var _loc2_ = FrameTimer.mEvents;
      if(queuedEvent)
      {
         _loc2_ = FrameTimer.mQueuedEvents;
      }
      for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         _loc3_ = _loc2_[_loc1_];
         if(id == _loc3_.id)
         {
            _loc3_ = null;
            _loc2_.splice(_loc1_, 1);
            return;
         }
      }
   }
   static function queue(time, event, args, scope) /*: 7 6 2 4 5 */
   {
      FrameTimer.mQueuedEvents.push({total: time * FrameTimer.FPS, event: event, args: args, id: FrameTimer.mLastID++, scope: scope});
      return FrameTimer.mLastID;
   }
   static function startQueuedEvents()
   {
      if(!FrameTimer.mClip.onEnterFrame)
      {
         FrameTimer.mUpdateQueuedEvents = true;
         FrameTimer.mQueuedEventTime = 0;
         FrameTimer.mQueuedEvents.sortOn("total", Array.NUMERIC);
         FrameTimer.mCurrentQueuedEvent = FrameTimer.mQueuedEvents.shift();
         FrameTimer.mClip.onEnterFrame = mx.utils.Delegate.create(FrameTimer, FrameTimer.update);
      }
   }
   static function stopQueuedEvents()
   {
      if(!FrameTimer.mTimerStarted)
      {
         FrameTimer.mClip.onEnterFrame = null;
      }
      FrameTimer.mUpdateQueuedEvents = false;
      FrameTimer.mQueuedEventTime = 0;
   }
   static function stopTimer()
   {
      if(!FrameTimer.mUpdateQueuedEvents)
      {
         FrameTimer.mClip.onEnterFrame = null;
      }
      FrameTimer.mTimerStarted = false;
   }
   static function updateEvents()
   {
      var _loc1_ = undefined;
      for(var _loc2_ = 0; _loc2_ < FrameTimer.mEvents.length; _loc2_++)
      {
         _loc1_ = FrameTimer.mEvents[_loc2_];
         if(_loc1_.time >= _loc1_.total)
         {
            _loc1_.time = 0;
            FrameTimer.doEvent(_loc1_);
         }
         else
         {
            _loc1_.time += FrameTimer.UPDATE_RATE;
         }
      }
   }
   static function updateQueuedEvents() /*: 3 */
   {
      if(FrameTimer.mQueuedEventTime >= FrameTimer.mCurrentQueuedEvent.total)
      {
         FrameTimer.doEvent(FrameTimer.mCurrentQueuedEvent, true);
         if(FrameTimer.mQueuedEvents.length > 0)
         {
            _loc1_ = FrameTimer.mQueuedEvents.shift();
            FrameTimer.mCurrentQueuedEvent = _loc1_;
         }
         else
         {
            FrameTimer.stopQueuedEvents();
            FrameTimer.dispatchEvent({type: "AllQueuedEventsComplete"});
         }
      }
      FrameTimer.mQueuedEventTime += FrameTimer.UPDATE_RATE;
   }
   static function update() /*: 2 */
   {
      if(FrameTimer.mTimerStarted)
      {
         if(FrameTimer.mEvents.length == 0)
         {
            FrameTimer.stopTimer();
            FrameTimer.dispatchEvent({type: "AllEventsComplete"});
         }
         else
         {
            FrameTimer.updateEvents();
         }
      }
      if(FrameTimer.mUpdateQueuedEvents)
      {
         FrameTimer.updateQueuedEvents();
      }
   }
   static function doEvent(event, queuedEvent)
   {
      var _loc3_ = event.event;
      var _loc2_ = FrameTimer.mScope;
      if(event.scope != undefined)
      {
         _loc2_ = event.scope;
      }
      _loc3_.apply(_loc2_, event.args);
      if(!queuedEvent)
      {
         FrameTimer.clearTimer(event.id);
      }
   }
}
