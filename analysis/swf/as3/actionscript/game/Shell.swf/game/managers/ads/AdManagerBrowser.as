package game.managers.ads
{
   import engine.group.Group;
   import game.data.ads.AdData;
   import game.data.ads.AdSettingsData;
   import game.data.ads.AdvertisingConstants;
   import game.proxy.browser.AdProxyUtils;
   import game.util.PlatformUtils;
   
   public class AdManagerBrowser extends AdManager
   {
      
      public var wrapperManager:AdWrapperManager;
      
      public function AdManagerBrowser()
      {
         super();
      }
      
      override public function init(adTypes:Array) : void
      {
         super.init(adTypes);
         _adSettings = new AdSettingsData();
         wrapperManager = new AdWrapperManager(shellApi);
         if(PlatformUtils.inBrowser)
         {
            AdProxyUtils.getCampaignsFromLSO(AdManager(this),super.adTypes);
         }
      }
      
      override protected function handleSceneLoaded(scene:Group) : void
      {
         super.handleSceneLoaded(scene);
         if(shellApi.island != "lands" || _sceneType == "mainstreet")
         {
            if(shellApi.island != "photoBoothIsland")
            {
               handleWrapper();
            }
         }
      }
      
      public function getMapAdDrivers() : Array
      {
         var adDriver:AdData = null;
         var count:int = 0;
         var arr:Array = [];
         for each(var type:String in AdvertisingConstants.MAP_ADS_LIST)
         {
            count++;
            adDriver = getAdData(type,false);
            if(adDriver)
            {
               arr.push(adDriver.campaign_name);
               trace("AdManagerBrowser :: Map Ad Driver: slot: " + count + ", campaign name: " + adDriver.campaign_name);
            }
         }
         return arr;
      }
      
      public function handleWrapper(forceOffMain:Boolean = false) : void
      {
         wrapperManager.doWrapper(forceOffMain,_sceneType,_as2Island);
      }
      
      public function getWrapperCampaign() : String
      {
         var wrapperData:AdData = getAdData("Wrapper",true);
         if(wrapperData == null)
         {
            trace("AdManager: getWrapperCampaign: null");
            return null;
         }
         trace("AdManager: getWrapperCampaign: " + wrapperData.campaign_name);
         return wrapperData.campaign_name;
      }
      
      public function getWrapperClickURL() : String
      {
         var wrapperData:AdData = getAdData("Wrapper",true);
         if(wrapperData == null)
         {
            return null;
         }
         return wrapperData.clickURL;
      }
      
      public function getWrapperImpressionURL() : String
      {
         var wrapperData:AdData = getAdData("Wrapper",true);
         if(wrapperData == null)
         {
            return null;
         }
         return wrapperData.impressionURL;
      }
   }
}

