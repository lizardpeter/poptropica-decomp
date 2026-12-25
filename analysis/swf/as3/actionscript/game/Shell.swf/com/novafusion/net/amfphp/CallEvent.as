package com.novafusion.net.amfphp
{
   import flash.events.Event;
   
   public class CallEvent extends Event
   {
      
      public static const RESULT:String = "amfphpResult";
      
      public static const FAULT:String = "amfphpFault";
      
      public var resultType:String;
      
      public var callId:uint;
      
      public var result:Object;
      
      public var fault:Object;
      
      public var description:String;
      
      public function CallEvent(param1:String, param2:uint, param3:Object)
      {
         super(param1);
         if(param1 == "amfphpResult")
         {
            this.result = param3;
         }
         else if(param1 == "amfphpFault")
         {
            fault = param3;
            description = fault.description;
         }
         resultType = param1;
         this.callId = param2;
      }
   }
}

