package com.novafusion.net.amfphp
{
   import de.polygonal2.ds.HashMap;
   import de.polygonal2.ds.LinkedQueue;
   
   public class CallQueue
   {
      
      private var _nc:AmfphpGateway;
      
      private var _waiting:LinkedQueue = new LinkedQueue();
      
      private var _hanging:HashMap = new HashMap();
      
      private var _done:HashMap = new HashMap();
      
      private var _paused:Boolean = true;
      
      private var _started:Boolean = false;
      
      public var keepDoneCalls:Boolean;
      
      public var concurrentCalls:uint = 1;
      
      public var queueId:uint;
      
      public function CallQueue(param1:AmfphpGateway, ... rest)
      {
         super();
         _nc = param1;
         _nc.addCallQueue(this);
         addCalls.apply(this,rest);
      }
      
      public function call() : CallQueue
      {
         var _loc3_:uint = 0;
         var _loc1_:Call = null;
         var _loc2_:uint = concurrentCalls - _hanging.size;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(_waiting.size < 1)
            {
               break;
            }
            _loc1_ = _waiting.dequeue();
            _nc.talk(_loc1_);
            _hanging.insert(_loc1_.callId,_loc1_);
            _loc3_++;
         }
         return this;
      }
      
      public function callAll() : CallQueue
      {
         var _loc2_:uint = 0;
         var _loc1_:Call = null;
         _paused = true;
         _loc2_ = 0;
         while(_loc2_ < _waiting.size)
         {
            _loc1_ = _waiting.dequeue();
            _nc.talk(_loc1_);
            _hanging.insert(_loc1_.callId,_loc1_);
            _loc2_++;
         }
         return this;
      }
      
      public function addCalls(... rest) : CallQueue
      {
         for each(var _loc2_:Call in rest)
         {
            _loc2_ = _nc.addCall(_loc2_);
            _loc2_.addListeners(callResult,callResult);
            _waiting.enqueue(_loc2_);
         }
         return this;
      }
      
      public function start() : CallQueue
      {
         _paused = false;
         if(!_started)
         {
            _started = true;
            call();
         }
         return this;
      }
      
      public function stop() : CallQueue
      {
         _paused = true;
         return this;
      }
      
      private function callResult(param1:CallEvent) : void
      {
         var _loc2_:Call = _hanging.remove(param1.callId);
         if(keepDoneCalls)
         {
            _done.insert(_loc2_.callId,_loc2_);
         }
         if(!_paused)
         {
            call();
         }
      }
   }
}

