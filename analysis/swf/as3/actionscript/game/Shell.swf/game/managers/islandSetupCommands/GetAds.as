package game.managers.islandSetupCommands
{
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.command.CommandStep;
   import game.data.ads.AdvertisingConstants;
   import game.managers.ads.AdManager;
   import game.util.ProxyUtils;
   import game.utils.AdUtils;
   
   public class GetAds extends CommandStep
   {
      
      protected var _shellApi:ShellApi;
      
      protected var _nextIsland:String;
      
      protected var _newIsland:Boolean;
      
      public function GetAds(shellApi:ShellApi, nextIsland:String, newIsland:Boolean = true)
      {
         super();
         _shellApi = shellApi;
         _nextIsland = ProxyUtils.convertIslandToAS2Format(nextIsland);
         _newIsland = newIsland;
      }
      
      override public function execute() : void
      {
         var adManager:AdManager = null;
         var isMap:Boolean = false;
         var adTypes:Array = null;
         if(AppConfig.adsActive && _newIsland)
         {
            adManager = AdManager(_shellApi.adManager);
            isMap = false;
            if(_nextIsland == "Map")
            {
               isMap = true;
               if(AppConfig.mobile)
               {
                  adTypes = AdvertisingConstants.MMQ_LIST;
               }
               else
               {
                  adTypes = AdvertisingConstants.MAP_ADS_LIST;
               }
            }
            if(_shellApi.island && _nextIsland == "Custom")
            {
               adManager.saveSceneForEntrance();
            }
            if(AdUtils.isRealIsland(_nextIsland) || isMap)
            {
               adManager.getCampaignsForIsland(_nextIsland,adTypes,super.complete);
               return;
            }
         }
         super.complete();
      }
   }
}

