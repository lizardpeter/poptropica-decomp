package com.poptropica
{
   public class DebugConfig
   {
      
      public static var MODE_DESKTOP:String = "desktop";
      
      public static var MODE_DESKTOP_MOBILE_DLC:String = "desktop_mobile_dlc";
      
      public static var MODE_DESKTOP_MOBILE:String = "desktop_mobile";
      
      public static var MODE_MOBILE:String = "mobile";
      
      public static var MODE_BROWSER:String = "browser";
      
      public function DebugConfig()
      {
         super();
      }
      
      public static function setFlags(mode:String = "") : void
      {
         AppConfig.debug = true;
         AppConfig.verifyPathInManifest = false;
         AppConfig.forceBrowser = false;
         AppConfig.forceMobile = false;
         AppConfig.ignoreDLC = true;
         AppConfig.resetData = false;
         AppConfig.production = false;
         AppConfig.iapOn = true;
         AppConfig.networkAllowed = true;
         AppConfig.adsActive = true;
         AppConfig.adsFromCMS = true;
         switch(mode)
         {
            case MODE_DESKTOP:
               break;
            case MODE_DESKTOP_MOBILE:
               AppConfig.forceMobile = true;
               AppConfig.ignoreDLC = true;
               break;
            case MODE_DESKTOP_MOBILE_DLC:
               AppConfig.forceMobile = true;
               AppConfig.ignoreDLC = false;
               break;
            case MODE_MOBILE:
               AppConfig.forceMobile = false;
               AppConfig.verifyPathInManifest = false;
               AppConfig.ignoreDLC = false;
               break;
            case MODE_BROWSER:
               AppConfig.minimumQuality = 50;
               AppConfig.verifyPathInManifest = false;
               AppConfig.forceBrowser = false;
         }
      }
   }
}

