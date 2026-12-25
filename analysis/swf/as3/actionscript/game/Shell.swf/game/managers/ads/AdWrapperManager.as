package game.managers.ads
{
   import engine.ShellApi;
   import flash.external.ExternalInterface;
   import flash.system.Security;
   import game.data.ads.AdData;
   import game.util.ProxyUtils;
   import game.utils.AdUtils;
   
   public class AdWrapperManager
   {
      
      private var _shellApi:ShellApi;
      
      private var _lastWrapper:String = "";
      
      private var _wrapperData:AdData;
      
      private var _expired:String;
      
      public function AdWrapperManager(shellApi:ShellApi)
      {
         super();
         _shellApi = shellApi;
         if(ExternalInterface.available)
         {
            Security.allowDomain("*");
            try
            {
               trace("AdWrapperManager: add callbacks");
               ExternalInterface.addCallback("clickLeftWrapper",clickLeftWrapper);
               ExternalInterface.addCallback("clickRightWrapper",clickRightWrapper);
            }
            catch(error:SecurityError)
            {
               trace("AdWrapperManager: A SecurityError occurred: " + error.message);
            }
            catch(error:Error)
            {
               trace("AdWrapperManager: An Error occurred: " + error.message);
            }
         }
      }
      
      public function clearWrapper() : void
      {
         trace("AdWrapperManager: clear wrapper");
         _lastWrapper = "";
         _wrapperData = null;
         if(ExternalInterface.available)
         {
            ExternalInterface.call("clearWrapper");
         }
      }
      
      public function expireMainStreetWrapper() : void
      {
         trace("AdWrapperManager: expire main street wrapper");
         var wrapperData:AdData = _shellApi.adManager.getAdData("Wrapper",false);
         if(wrapperData)
         {
            _expired = wrapperData.campaign_name;
         }
         clearWrapper();
      }
      
      public function doWrapper(forceOffMain:Boolean, sceneType:String, island:String) : void
      {
         var wrapperType:String = null;
         var wrapperChoice:String = null;
         var adManager:AdManager = AdManager(_shellApi.adManager);
         var offMain:Boolean = true;
         _wrapperData = null;
         var needsAdInventoryTracking:Boolean = false;
         if(forceOffMain)
         {
            trace("AdWrapperManager: load wrapper for forced off-main street");
         }
         else
         {
            offMain = adManager.offMain;
         }
         switch(sceneType)
         {
            case "cutscene":
               trace("AdWrapperManager: Don\'t show wrapper on cut scene");
               break;
            case "billboard":
               trace("AdWrapperManager: Don\'t load wrapper on billboard scene.");
               if(!adManager.defaultOffMain)
               {
                  needsAdInventoryTracking = true;
               }
               break;
            case "adinterior":
               trace("AdWrapperManager: Don\'t load wrapper in ad interior.");
               break;
            default:
               trace("AdWrapperManager: Checking for wrapper for " + sceneType);
               if(offMain)
               {
                  needsAdInventoryTracking = true;
                  wrapperType = "offMain";
               }
               else
               {
                  wrapperType = "onMain";
                  if(!adManager.defaultOffMain)
                  {
                     needsAdInventoryTracking = true;
                  }
               }
               _wrapperData = adManager.getAdData("Wrapper",offMain,true);
               if(_wrapperData != null)
               {
                  if(_wrapperData.campaign_name == _expired)
                  {
                     trace("AdWrapperManager: main street wrapper has expired, don\'t display it");
                     _wrapperData = null;
                  }
                  else if(offMain && _wrapperData.campaign_name.toLowerCase().indexOf("branded") != -1 && AdUtils.checkBranding(_shellApi.sceneManager.currentScene,_wrapperData.campaign_name))
                  {
                     trace("AdWrapperManager: branded off main wrapper has expired, don\'t display it");
                     _wrapperData = null;
                  }
                  else
                  {
                     trace("AdWrapperManager: load wrapper: offMain: " + offMain);
                     sendWrapper(offMain,wrapperType);
                  }
               }
         }
         if(needsAdInventoryTracking)
         {
            if(adManager.defaultOffMain)
            {
               wrapperChoice = "Wrapper Off Main";
            }
            else
            {
               wrapperChoice = "Wrapper On Main";
            }
            adManager.track("AdInventory","AdSpotPresented",wrapperChoice);
         }
         if(_wrapperData == null)
         {
            trace("AdWrapperManager: No wrapper to show");
            _lastWrapper = "";
            if(ExternalInterface.available)
            {
               ExternalInterface.call("clearWrapper");
            }
         }
      }
      
      private function sendWrapper(offMain:Boolean, wrapperType:String) : void
      {
         var age:int = 0;
         var grade:String = null;
         var gender:String = null;
         if(_wrapperData == null)
         {
            trace("AdWrapperManager: error: no data to send to wrapper!");
         }
         else
         {
            trace("AdWrapperManager: wrapperLoaded: campaign: " + _wrapperData.campaign_name + ", left: " + _wrapperData.leftWrapper + ", right: " + _wrapperData.rightWrapper + ", offMain: " + offMain);
            AdManager(_shellApi.adManager).track(_wrapperData.campaign_name,"AdImpression","Wrapper",wrapperType);
            AdUtils.sendTrackingPixels(_shellApi,_wrapperData.impressionURL);
            if(_wrapperData.campaign_name != _lastWrapper)
            {
               trace("AdWrapperManager: wrapper displayed on page");
               _lastWrapper = _wrapperData.campaign_name;
               if(ExternalInterface.available)
               {
                  age = _shellApi.profileManager.active.age;
                  if(age == 0)
                  {
                     age = 6;
                  }
                  grade = String(age - 5);
                  gender = ProxyUtils.convertGenderToServerFormat(_shellApi.profileManager.active.gender);
                  if(_wrapperData.campaign_name && _wrapperData.campaign_name != "")
                  {
                     ExternalInterface.call("showWrapper",_wrapperData.campaign_name,_wrapperData.clickURL,_wrapperData.leftWrapper,_wrapperData.rightWrapper);
                  }
               }
            }
         }
      }
      
      public function clickLeftWrapper() : void
      {
         var urlArr:Array = null;
         if(_wrapperData == null)
         {
            trace("AdWrapperManager: click left wrapper: no data");
         }
         else
         {
            trace("AdWrapperManager: click left wrapper success");
            _shellApi.adManager.track(_wrapperData.campaign_name,"ClickToSponsor","Wrapper","Left");
            urlArr = AdUtils.parseURLs(_wrapperData.clickURL);
            AdUtils.openSponsorURL(_shellApi,urlArr[0]);
            checkBrandedWrapper();
         }
      }
      
      public function clickRightWrapper() : void
      {
         var urlArr:Array = null;
         var index:int = 0;
         if(_wrapperData == null)
         {
            trace("AdWrapperManager: click right wrapper: no data");
         }
         else
         {
            trace("AdWrapperManager: click right wrapper success");
            _shellApi.adManager.track(_wrapperData.campaign_name,"ClickToSponsor","Wrapper","Right");
            urlArr = AdUtils.parseURLs(_wrapperData.clickURL);
            index = 1;
            if(urlArr.length == 1)
            {
               index = 0;
            }
            AdUtils.openSponsorURL(_shellApi,urlArr[index]);
            checkBrandedWrapper();
         }
      }
      
      private function checkBrandedWrapper() : void
      {
         if(_wrapperData.campaign_name.toLowerCase().indexOf("branded") != -1 && _wrapperData.offMain)
         {
            AdUtils.interactWithCampaign(_shellApi.sceneManager.currentScene,_wrapperData.campaign_name,true);
         }
      }
   }
}

