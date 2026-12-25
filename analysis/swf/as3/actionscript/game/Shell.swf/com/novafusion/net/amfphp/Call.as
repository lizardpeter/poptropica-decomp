package com.novafusion.net.amfphp
{
   import flash.events.EventDispatcher;
   import flash.net.Responder;
   
   public class Call extends EventDispatcher
   {
      
      public var responder:Responder;
      
      public var callId:uint;
      
      public var result:Object;
      
      public var fault:Object;
      
      public var service:String;
      
      public var params:Array;
      
      public var autoTraceResults:Boolean;
      
      public var autoTraceFaults:Boolean;
      
      public function Call(param1:String, ... rest)
      {
         super();
         responder = new Responder(this.onResult,this.onFault);
         this.service = param1;
         this.params = rest;
      }
      
      public function addParams(... rest) : Call
      {
         this.params.push.apply(this,rest);
         return this;
      }
      
      public function addListeners(param1:Function = null, param2:Function = null) : Call
      {
         if(param1 != null)
         {
            addEventListener("amfphpResult",param1);
         }
         if(param2 != null)
         {
            addEventListener("amfphpFault",param2);
         }
         return this;
      }
      
      public function removeListeners(param1:Function = null, param2:Function = null) : Call
      {
         if(param1 != null)
         {
            removeEventListener("amfphpResult",param1);
         }
         if(param2 != null)
         {
            removeEventListener("amfphpFault",param2);
         }
         return this;
      }
      
      private function onResult(param1:Object) : void
      {
         this.result = param1;
         dispatchEvent(new CallEvent("amfphpResult",callId,param1));
         if(autoTraceResults === true)
         {
            trace("--- Call " + callId + " AUTO RESULT TRACE ---\n" + param1 + "\n" + "--------------------------------");
         }
      }
      
      private function onFault(param1:Object) : void
      {
         this.fault = param1;
         dispatchEvent(new CallEvent("amfphpFault",callId,param1));
         if(autoTraceFaults === true)
         {
            trace("--- Call " + callId + " AUTO FAULT TRACE ---\n" + param1.description + "\n" + "-------------------------------");
         }
      }
   }
}

