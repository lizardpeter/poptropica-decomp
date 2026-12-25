package com.novafusion.net.amfphp
{
   import de.polygonal2.ds.HashMap;
   import de.polygonal2.ds.Iterator;
   import flash.net.NetConnection;
   import flash.net.Responder;
   
   public class AmfphpGateway extends NetConnection
   {
      
      private var _resultListener:Function;
      
      private var _faultListener:Function;
      
      private var _gateway:String;
      
      private var _services:Array = [];
      
      private var _calls:HashMap = new HashMap();
      
      private var _sets:HashMap = new HashMap();
      
      private var _queues:HashMap = new HashMap();
      
      public var serviceStoring:Boolean = true;
      
      public function AmfphpGateway(param1:String = "http://localhost/amfphp/gateway.php", ... rest)
      {
         super();
         _gateway = param1;
         _services.push.apply(this,rest);
         if(_gateway != "")
         {
            connect(this._gateway);
         }
      }
      
      override public function call(param1:String, param2:Responder, ... rest) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         if(serviceStoring && param1.search(/^\$\d/) > -1)
         {
            _loc5_ = param1.search(/\d/);
            _loc4_ = Number(param1.substr(_loc5_,_loc5_)) - 1;
            param1 = param1.replace(/^\$\d/,_services[_loc4_]);
         }
         rest.unshift(param1,param2);
         super.call.apply(this,rest);
      }
      
      public function talk(... rest) : void
      {
         var _loc4_:Call = this.addCall.apply(this,rest);
         var _loc3_:Array = [null,null];
         if(_loc4_.hasEventListener("amfphpResult") === false && _resultListener != null)
         {
            _loc3_[0] = _resultListener;
            _loc4_.autoTraceResults = false;
         }
         if(_loc4_.hasEventListener("amfphpFault") === false && _faultListener != null)
         {
            _loc3_[1] = _faultListener;
            _loc4_.autoTraceFaults = false;
         }
         _loc4_.addListeners(_loc3_[0],_loc3_[1]);
         var _loc2_:Array = [_loc4_.service,_loc4_.responder];
         _loc2_.push.apply(this,_loc4_.params);
         call.apply(this,_loc2_);
      }
      
      public function addCall(... rest) : Call
      {
         var _loc3_:Iterator = null;
         var _loc4_:Call = null;
         var _loc2_:Array = [null,null];
         if(rest[0] is Call)
         {
            _loc4_ = rest[0];
            _loc3_ = _calls.getIterator();
            while(_loc3_.hasNext())
            {
               if(_loc3_.data.service === _loc4_.service && _loc3_.data.params == _loc4_.params)
               {
                  return _loc3_.data;
               }
               _loc3_.next();
            }
         }
         else if(rest[0] is String)
         {
            _loc4_ = new Call(rest[0]);
            rest.shift();
            _loc4_.addParams.apply(_loc4_,rest);
         }
         var _loc5_:uint = uint(_calls.size);
         _loc4_.callId = _loc5_;
         if(_loc4_.hasEventListener("amfphpResult") === false && _resultListener != null)
         {
            _loc2_[0] = _resultListener;
            _loc4_.autoTraceResults = false;
         }
         if(_loc4_.hasEventListener("amfphpFault") === false && _faultListener != null)
         {
            _loc2_[1] = _faultListener;
            _loc4_.autoTraceFaults = false;
         }
         _loc4_.addListeners(_loc2_[0],_loc2_[1]);
         _calls.insert(_loc5_,_loc4_);
         return _loc4_;
      }
      
      public function addCallSet(param1:CallSet) : CallSet
      {
         param1.setId = _sets.size;
         _sets.insert(param1.setId,param1);
         return param1;
      }
      
      public function addCallQueue(param1:CallQueue) : CallQueue
      {
         param1.queueId = _queues.size;
         _queues.insert(param1.queueId,param1);
         return param1;
      }
      
      public function getCallId(param1:uint = 0) : uint
      {
         return _calls.size - param1;
      }
      
      public function getSetId(param1:uint = 0) : uint
      {
         return _sets.size - param1;
      }
      
      public function getQueueId(param1:uint = 0) : uint
      {
         return _queues.size - param1;
      }
      
      public function addServices(... rest) : void
      {
         for each(var _loc2_:String in rest)
         {
            _services.push(_loc2_);
         }
      }
      
      public function removeServices(... rest) : void
      {
         for each(var _loc2_:String in rest)
         {
            _services.splice(_services.indexOf(_loc2_),1);
         }
      }
      
      public function setListeners(param1:Function = null, param2:Function = null, param3:int = -1) : void
      {
         var _loc5_:Iterator = null;
         var _loc4_:Call = null;
         removeListeners(param3);
         if(param3 < 0)
         {
            _resultListener = param1;
            _faultListener = param2;
            _loc5_ = _calls.getIterator();
            while(_loc5_.hasNext())
            {
               (_loc5_.data as Call).addListeners(_resultListener,_faultListener);
               _loc5_.next();
            }
         }
         else
         {
            _loc4_ = _calls.find(param3) as Call;
            if(_loc4_ != null)
            {
               _loc4_.addListeners(param1,param2);
            }
         }
      }
      
      public function removeListeners(param1:int = -1) : void
      {
         var _loc3_:Iterator = null;
         var _loc2_:Call = null;
         if(param1 < 0)
         {
            _loc3_ = _calls.getIterator();
            while(_loc3_.hasNext())
            {
               (_loc3_.data as Call).removeListeners(_resultListener,_faultListener);
               _loc3_.next();
            }
         }
         else
         {
            _loc2_ = _calls.find(param1) as Call;
            if(_loc2_ != null)
            {
               _loc2_.removeListeners(_resultListener,_faultListener);
            }
         }
      }
      
      public function get gateway() : String
      {
         return _gateway;
      }
      
      public function set gateway(param1:String) : void
      {
         _gateway = param1;
         if(gateway != "")
         {
            close();
            connect(_gateway);
         }
         else
         {
            close();
         }
      }
   }
}

