package com.novafusion.net.amfphp
{
   import de.polygonal2.ds.HashMap;
   import de.polygonal2.ds.Iterator;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CallSet extends EventDispatcher
   {
      
      private var _connection:AmfphpGateway;
      
      private var _calls:HashMap = new HashMap();
      
      private var _timer:Timer;
      
      private var _timerListener:Function;
      
      private var _waitDuration:uint;
      
      private var _timerCalls:uint;
      
      public var setId:uint;
      
      public function CallSet(param1:AmfphpGateway, ... rest)
      {
         super();
         _connection = param1;
         _connection.addCallSet(this);
         addCalls.apply(this,rest);
      }
      
      public function call(param1:TimerEvent = null) : CallSet
      {
         if(param1 != null)
         {
            _timerCalls = _timerCalls + 1;
            dispatchEvent(param1);
         }
         var _loc2_:Iterator = _calls.getIterator();
         while(_loc2_.hasNext())
         {
            _connection.talk(_loc2_.next());
         }
         return this;
      }
      
      public function addCalls(... rest) : CallSet
      {
         var _loc3_:Call = null;
         for each(var _loc2_:Call in rest)
         {
            _loc3_ = _connection.addCall(_loc2_);
            _calls.insert(_loc3_.callId,_loc3_);
         }
         return this;
      }
      
      public function setupTimer(param1:uint = 1000, param2:Boolean = false) : CallSet
      {
         if(_timer != null)
         {
            _timer = null;
         }
         _waitDuration = param1;
         _timer = new Timer(_waitDuration);
         _timer.addEventListener("timer",call);
         if(param2)
         {
            _timer.start();
         }
         return this;
      }
      
      public function startTimer() : CallSet
      {
         _timer.start();
         return this;
      }
      
      public function stopTimer() : CallSet
      {
         _timer.stop();
         return this;
      }
      
      public function setTimerListener(param1:Function) : CallSet
      {
         _timerListener = param1;
         addEventListener("timer",_timerListener);
         return this;
      }
      
      public function removeTimerListener() : CallSet
      {
         if(_timerListener != null)
         {
            _timerListener = null;
            removeEventListener("timer",_timerListener);
         }
         return this;
      }
   }
}

