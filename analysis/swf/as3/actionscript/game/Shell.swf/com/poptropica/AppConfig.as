package com.poptropica
{
   public class AppConfig
   {
      
      public static var production:Boolean = false;
      
      public static var mobile:Boolean = false;
      
      public static var isAndroid:Boolean = false;
      
      public static var iapOn:Boolean = false;
      
      public static var networkAllowed:Boolean = true;
      
      public static var storeToExternal:Boolean = false;
      
      public static var retrieveFromExternal:Boolean = false;
      
      public static var appVersionNumber:String;
      
      public static var assetHost:String;
      
      public static var appVersionString:String;
      
      public static var appUpdated:Boolean = false;
      
      public static var zipfilesVersion:String = "0.0.0";
      
      public static var multiplayerZone:String = "Poptropica_0218";
      
      public static var minimumQuality:int = 0;
      
      public static var timeLimitForSecondaryContent:int = 7000;
      
      public static var applicationUrl:String;
      
      private static var _platformType:String;
      
      public static var mobileOS:String;
      
      public static const ANDROID:String = "android";
      
      public static const FIRE_OS:String = "amazon";
      
      public static const IOS:String = "iOS";
      
      public static var debug:Boolean = false;
      
      public static var verifyPathInManifest:Boolean = false;
      
      public static var forceMobile:Boolean = false;
      
      public static var forceBrowser:Boolean = false;
      
      public static var ignoreDLC:Boolean = false;
      
      public static var resetData:Boolean = false;
      
      public static var loadMissingPartsFromServer:Boolean = true;
      
      public static var suppressLoadErrorMessages:Boolean = false;
      
      public static var logLevel:uint;
      
      public static var adsActive:Boolean = false;
      
      public static var adsFromCMS:Boolean = false;
      
      public function AppConfig()
      {
         super();
      }
      
      public static function set platformType(param1:String) : void
      {
         _platformType = param1;
      }
      
      public static function get platformType() : String
      {
         if(AppConfig.forceMobile)
         {
            return "mobile";
         }
         return _platformType;
      }
   }
}

