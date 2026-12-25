package game.util
{
   import com.poptropica.AppConfig;
   import flash.system.Capabilities;
   
   public class PlatformUtils
   {
      
      public function PlatformUtils()
      {
         super();
      }
      
      public static function get isMobileOS() : Boolean
      {
         if(AppConfig.forceMobile)
         {
            return true;
         }
         return AppConfig.mobile;
      }
      
      public static function get isAndroid() : Boolean
      {
         if(PlatformUtils.isMobileOS)
         {
            return AppConfig.mobileOS == "android";
         }
         return false;
      }
      
      public static function get isIOS() : Boolean
      {
         if(PlatformUtils.isMobileOS)
         {
            return AppConfig.mobileOS == "iOS";
         }
         return false;
      }
      
      public static function get isDesktop() : Boolean
      {
         if(AppConfig.forceMobile)
         {
            return false;
         }
         return !AppConfig.mobile;
      }
      
      public static function get platformDescription() : String
      {
         var _loc1_:String = AppConfig.platformType;
         if(_loc1_)
         {
            switch(AppConfig.mobileOS)
            {
               case "android":
               case "amazon":
                  _loc1_ += "-" + AppConfig.mobileOS;
            }
         }
         return _loc1_;
      }
      
      public static function get inBrowser() : Boolean
      {
         return "PlugIn" == Capabilities.playerType || "ActiveX" == Capabilities.playerType;
      }
   }
}

