package com.poptropica.platformSpecific.mobile.android
{
   import com.poptropica.platformSpecific.mobile.IDeviceCheck;
   import com.poptropica.platformSpecific.mobile.android.deviceInfo.NativeDeviceInfo;
   import com.poptropica.platformSpecific.mobile.android.deviceInfo.NativeDeviceProperties;
   import flash.system.Capabilities;
   
   public class AndroidDeviceCheck implements IDeviceCheck
   {
      
      private static const LDPI:int = 120;
      
      private static const MDPI:int = 160;
      
      private static const HDPI:int = 240;
      
      private static const XHDPI:int = 320;
      
      private static const XXHDPI:int = 480;
      
      private static const XXXHDPI:int = 640;
      
      public function AndroidDeviceCheck()
      {
         super();
      }
      
      public function getDevice() : String
      {
         loadDeviceInfo();
         return NativeDeviceProperties.PRODUCT_MODEL.value;
      }
      
      public function getDeviceLevel() : int
      {
         var _loc1_:int = 0;
         getDevice();
         var _loc2_:int = int(NativeDeviceProperties.LCD_DENSITY.value);
         if(_loc2_ == 0)
         {
            _loc2_ = getDPI();
         }
         if(_loc2_ >= 480)
         {
            _loc1_ = 100;
         }
         else if(_loc2_ >= 320)
         {
            _loc1_ = 80;
         }
         else if(_loc2_ >= 240)
         {
            _loc1_ = 60;
         }
         else if(_loc2_ >= 160)
         {
            _loc1_ = 50;
         }
         else if(_loc2_ >= 120)
         {
            _loc1_ = 40;
         }
         else
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      private function getDPI() : int
      {
         var _loc2_:int = Capabilities.screenDPI;
         var _loc3_:String = unescape(Capabilities.serverString);
         var _loc1_:int = int(_loc3_.split("&DP=",2)[1]);
         return Math.max(_loc2_,_loc1_);
      }
      
      private function loadDeviceInfo() : void
      {
         var _loc1_:NativeDeviceInfo = new NativeDeviceInfo();
         _loc1_.setDebug(true);
         _loc1_.parse();
      }
   }
}

