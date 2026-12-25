package game.data.ads
{
   import game.util.DataUtils;
   
   public class AdSettingsData
   {
      
      public static const AppleStoreURL:String = "https://itunes.apple.com/us/app/poptropica/id818709874?mt=8";
      
      public static const GooglePlayStoreURL:String = "https://play.google.com/store/apps/details?id=air.com.pearsoned.poptropica";
      
      public var forceMSinBB:Boolean = false;
      
      public var forceMSinBBMobile:Boolean = false;
      
      public var carouselDelay:int = 10;
      
      public var bumperDelay:Number = 3;
      
      public var brandingDelay:Number = 15;
      
      public var networkAdsMobile:Boolean = true;
      
      public var custom1:String;
      
      public var custom2:String;
      
      public var custom3:String;
      
      public var custom4:String;
      
      public function AdSettingsData()
      {
         super();
      }
      
      public static function parse(xml:XML) : AdSettingsData
      {
         var delay:Number = NaN;
         var data:AdSettingsData = new AdSettingsData();
         if(xml != null)
         {
            data.forceMSinBB = DataUtils.getBoolean(xml.forceMSinBB);
            data.forceMSinBBMobile = DataUtils.getBoolean(xml.forceMSinBBMobile);
            delay = DataUtils.getNumber(xml.carouselDelay);
            if(!isNaN(delay))
            {
               data.carouselDelay = delay;
            }
            delay = DataUtils.getNumber(xml.bumperDelay);
            if(!isNaN(delay))
            {
               data.bumperDelay = delay;
            }
            delay = DataUtils.getNumber(xml.brandingDelay);
            if(!isNaN(delay))
            {
               data.brandingDelay = delay;
            }
            if(xml.networkAdsMobile)
            {
               data.networkAdsMobile = DataUtils.getBoolean(xml.networkAdsMobile);
            }
            data.custom1 = String(xml.custom1);
            data.custom2 = String(xml.custom2);
            data.custom3 = String(xml.custom3);
            data.custom4 = String(xml.custom4);
         }
         return data;
      }
   }
}

