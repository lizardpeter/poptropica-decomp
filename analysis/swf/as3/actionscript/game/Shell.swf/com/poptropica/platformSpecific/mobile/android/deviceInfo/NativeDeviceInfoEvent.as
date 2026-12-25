package com.poptropica.platformSpecific.mobile.android.deviceInfo
{
   import flash.events.Event;
   
   public class NativeDeviceInfoEvent extends Event
   {
      
      public static const PROPERTIES_PARSED:String = "NativeDeviceInfoEvent.PROPERTIES_PARSED";
      
      public function NativeDeviceInfoEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      override public function clone() : Event
      {
         return super.clone();
      }
   }
}

