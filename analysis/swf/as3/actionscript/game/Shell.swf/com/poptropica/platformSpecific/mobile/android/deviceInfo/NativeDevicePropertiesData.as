package com.poptropica.platformSpecific.mobile.android.deviceInfo
{
   public class NativeDevicePropertiesData
   {
      
      private var _configKey:String;
      
      private var _value:String;
      
      private var _label:String;
      
      public function NativeDevicePropertiesData(param1:String, param2:String)
      {
         super();
         _configKey = param1;
         _label = param2;
      }
      
      public function get configKey() : String
      {
         return _configKey;
      }
      
      public function set configKey(param1:String) : void
      {
         _configKey = param1;
      }
      
      public function get value() : String
      {
         return _value;
      }
      
      public function set value(param1:String) : void
      {
         _value = param1;
      }
      
      public function get label() : String
      {
         return _label;
      }
      
      public function set label(param1:String) : void
      {
         _label = param1;
      }
   }
}

