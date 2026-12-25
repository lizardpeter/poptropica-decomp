package com.poptropica.platformSpecific.mobile.android.deviceInfo
{
   import flash.events.EventDispatcher;
   import flash.filesystem.File;
   import flash.filesystem.FileStream;
   
   public class NativeDeviceInfo extends EventDispatcher
   {
      
      private static const PROP_FILE_ON_DEVICE:String = "/system/build.prop";
      
      private var _debug:Boolean;
      
      private var _fileName:String;
      
      public function NativeDeviceInfo(param1:String = "/system/build.prop", param2:Boolean = false)
      {
         super();
         _debug = param2;
         _fileName = param1;
      }
      
      public function parse() : void
      {
         var _loc1_:File = null;
         var _loc8_:FileStream = null;
         var _loc6_:String = null;
         var _loc3_:RegExp = null;
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         try
         {
            _loc1_ = new File();
            _loc1_.nativePath = _fileName;
            _loc8_ = new FileStream();
            _loc8_.open(_loc1_,"read");
            _loc6_ = _loc8_.readUTFBytes(_loc8_.bytesAvailable);
            _loc6_ = _loc6_.replace(File.lineEnding,"\n");
            _loc8_.close();
            _loc3_ = /\r?\n/;
            _loc7_ = _loc6_.split(_loc3_);
            _loc4_ = 0;
            while(_loc4_ < _loc7_.length)
            {
               _loc2_ = String(_loc7_[_loc4_]);
               if(_loc2_ != "")
               {
                  if(_loc2_.search("#") == -1)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < NativeDeviceProperties.DEVICE_PROPERTIES.length)
                     {
                        if(_loc2_.search(NativeDevicePropertiesData(NativeDeviceProperties.DEVICE_PROPERTIES[_loc5_]).configKey) != -1)
                        {
                           NativeDevicePropertiesData(NativeDeviceProperties.DEVICE_PROPERTIES[_loc5_]).value = _loc2_.split("=")[1];
                           if(_debug)
                           {
                              trace(NativeDevicePropertiesData(NativeDeviceProperties.DEVICE_PROPERTIES[_loc5_]).label + " - " + NativeDevicePropertiesData(NativeDeviceProperties.DEVICE_PROPERTIES[_loc5_]).value);
                              trace(NativeDevicePropertiesData(NativeDeviceProperties.OS_BUILD).label + " - " + NativeDevicePropertiesData(NativeDeviceProperties.OS_BUILD).value);
                           }
                           break;
                        }
                        _loc5_++;
                     }
                  }
               }
               _loc4_++;
            }
         }
         catch(e:Error)
         {
            trace("Error loading system info : " + e.message);
         }
         dispatchEvent(new NativeDeviceInfoEvent("NativeDeviceInfoEvent.PROPERTIES_PARSED"));
      }
      
      public function getDebug() : Boolean
      {
         return _debug;
      }
      
      public function setDebug(param1:Boolean) : void
      {
         _debug = param1;
      }
   }
}

