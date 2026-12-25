package com.poptropica.platformSpecific.mobile.ios
{
   import com.poptropica.platformSpecific.mobile.IDeviceCheck;
   import flash.system.Capabilities;
   
   public class IosDeviceCheck implements IDeviceCheck
   {
      
      public static const IPHONE_1G:String = "iPhone1,1";
      
      public static const IPHONE_3G:String = "iPhone1";
      
      public static const IPHONE_3GS:String = "iPhone2";
      
      public static const IPHONE_4:String = "iPhone3";
      
      public static const IPHONE_4S:String = "iPhone4";
      
      public static const IPHONE_5PLUS:String = "iPhone";
      
      public static const TOUCH_1G:String = "iPod1,1";
      
      public static const TOUCH_2G:String = "iPod2,1";
      
      public static const TOUCH_3G:String = "iPod3,1";
      
      public static const TOUCH_4G:String = "iPod4,1";
      
      public static const TOUCH_5PLUS:String = "iPod";
      
      public static const IPAD_1:String = "iPad1";
      
      public static const IPAD_2:String = "iPad2";
      
      public static const IPAD_3:String = "iPad3";
      
      public static const IPAD_4PLUS:String = "iPad";
      
      public static const UNKNOWN:String = "unknown";
      
      private static const DEVICES:Array = ["iPhone1,1","iPhone1","iPhone2","iPhone3","iPhone4","iPhone","iPad1","iPad2","iPad3","iPad","iPod1,1","iPod2,1","iPod3,1","iPod4,1","iPod"];
      
      public function IosDeviceCheck()
      {
         super();
      }
      
      public function getDevice() : String
      {
         var _loc2_:Array = Capabilities.os.split(" ");
         if(_loc2_[0] + " " + _loc2_[1] != "iPhone OS")
         {
            return "unknown";
         }
         for each(var _loc1_:String in DEVICES)
         {
            if(_loc2_[3].indexOf(_loc1_) != -1)
            {
               return _loc1_;
            }
         }
         return "unknown";
      }
      
      public function getDeviceLevel() : int
      {
         var _loc2_:int = 0;
         var _loc1_:String = getDevice();
         switch(_loc1_)
         {
            case "iPhone1,1":
            case "iPhone1":
            case "iPhone2":
            case "iPod1,1":
            case "iPod2,1":
            case "iPod3,1":
            case "iPod4,1":
            case "iPhone1,1":
            case "iPhone1,1":
            case "iPhone1,1":
               _loc2_ = 0;
               break;
            case "iPhone3":
            case "iPad1":
               _loc2_ = 20;
               break;
            case "iPhone4":
            case "iPad2":
            case "iPad3":
               _loc2_ = 40;
               break;
            case "iPhone":
            case "iPod":
            case "iPad":
            case "unknown":
            default:
               _loc2_ = 100;
         }
         return _loc2_;
      }
   }
}

