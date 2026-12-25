package game.managers.ads
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import com.supersonic.adobeair.Supersonic;
   import engine.group.Group;
   import engine.systems.AudioSystem;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import game.components.hit.Door;
   import game.data.ads.AdData;
   import game.data.ads.AdvertisingConstants;
   import game.data.dlc.DLCContentData;
   import game.data.scene.DoorData;
   import game.managers.DLCManager;
   import game.managers.interfaces.IDLCValidator;
   import game.proxy.browser.AdProxyUtils;
   import game.systems.PerformanceMonitorSystem;
   import game.util.ClassUtils;
   import game.utils.AdUtils;
   
   public class AdManagerMobile extends AdManager implements IDLCValidator
   {
      
      private var networkAdsEnabled:Boolean = false;
      
      private var networkAdsInitialized:Boolean = false;
      
      private var networkAdAvailable:Boolean = false;
      
      private var sceneAfterAd:DoorData = new DoorData();
      
      public function AdManagerMobile()
      {
         super();
         try
         {
            trace("NetworkAds: start");
            Supersonic.instance.addEventListener("onInterstitialInitSuccess",onInterstitialInitSuccess);
            Supersonic.instance.addEventListener("onInterstitialInitFailed",onInterstitialInitFailed);
            Supersonic.instance.addEventListener("onInterstitialReady",onInterstitialReady);
            Supersonic.instance.addEventListener("onInterstitialLoadFailed",onInterstitialLoadFailed);
            Supersonic.instance.addEventListener("onInterstitialOpen",onInterstitialOpen);
            Supersonic.instance.addEventListener("onInterstitialShowSuccess",onInterstitialShowSuccess);
            Supersonic.instance.addEventListener("onInterstitialShowFailed",onInterstitialShowFailed);
            Supersonic.instance.addEventListener("onInterstitialClick",onInterstitialClick);
            Supersonic.instance.addEventListener("onInterstitialClose",onInterstitialClose);
            networkAdsEnabled = true;
         }
         catch(e:Error)
         {
            trace("NetworkAds: can\'t initialize Supersonic");
         }
      }
      
      private function onInterstitialInitSuccess(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial init success");
         networkAdsInitialized = true;
      }
      
      private function onInterstitialInitFailed(event:DataEvent) : void
      {
         networkAdsInitialized = false;
         networkAdAvailable = false;
         trace("NetworkAds: interstitial init fail");
      }
      
      private function onInterstitialReady(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial load success");
         networkAdAvailable = true;
      }
      
      private function onInterstitialLoadFailed(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial load failed: " + event.data);
         networkAdAvailable = false;
      }
      
      private function onInterstitialOpen(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial start open");
         AudioSystem(shellApi.sceneManager.currentScene.getSystem(AudioSystem)).muteSounds();
      }
      
      private function onInterstitialShowSuccess(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial display successful");
         networkAdAvailable = false;
         AudioSystem(shellApi.sceneManager.currentScene.getSystem(AudioSystem)).muteSounds();
      }
      
      private function onInterstitialShowFailed(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial display fail: " + event.data);
         networkAdAvailable = false;
         goDestinationScene();
      }
      
      private function onInterstitialClick(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial clicked");
      }
      
      private function onInterstitialClose(event:DataEvent) : void
      {
         trace("NetworkAds: interstitial closed");
         AudioSystem(shellApi.sceneManager.currentScene.getSystem(AudioSystem)).unMuteSounds();
         PerformanceMonitorSystem(shellApi.sceneManager.currentScene.getSystem(PerformanceMonitorSystem)).handleActivate();
         goDestinationScene();
      }
      
      private function goDestinationScene() : void
      {
         trace("NetworkAds: going to scene: " + sceneAfterAd.destinationScene);
         var x:Number = sceneAfterAd.destinationSceneX;
         var y:Number = sceneAfterAd.destinationSceneY;
         var dir:String = sceneAfterAd.destinationSceneDirection;
         super.shellApi.loadScene(ClassUtils.getClassByName(sceneAfterAd.destinationScene),x,y,dir,NaN,0);
      }
      
      override public function init(adTypes:Array) : void
      {
         super.init(adTypes);
         _mainStreetType = "Mobile Main Street";
         _billboardType = "Mobile Billboard";
         _autocardType = "Mobile AutoCard";
         _npcFriendType = "Mobile NPC Friend";
         _vendorCartType = "Mobile Vendor Cart";
         _carouselType = "Home Mobile Carousel";
         _photoBoothType = "Mobile Photo Booth";
         _miniGameType = "Mobile Mini Game";
      }
      
      override protected function handleSceneLoaded(scene:Group) : void
      {
         var key:String = null;
         super.handleSceneLoaded(scene);
         if(super.shellApi.networkAvailable())
         {
            AdProxyUtils.sendCachedTrackingPixels();
         }
         if(_adSettings && !_adSettings.networkAdsMobile)
         {
            networkAdsEnabled = false;
            trace("NetworkAds: turned off");
            return;
         }
         if(networkAdsEnabled && !networkAdsInitialized)
         {
            trace("NetworkAds: initialize: " + AppConfig.mobileOS);
            var _loc3_:String = AppConfig.mobileOS;
            if("iOS" !== _loc3_)
            {
               trace("NetworkAds: disabled for " + AppConfig.mobileOS);
               networkAdsEnabled = false;
            }
            else
            {
               key = "494ca055";
            }
            if(key)
            {
               Supersonic.instance.initInterstitial(key,super.shellApi.profileManager.active.guid);
            }
         }
         if(networkAdsInitialized && !networkAdAvailable)
         {
            trace("NetworkAds: load display ad");
            Supersonic.instance.loadInterstitial();
         }
      }
      
      override public function doorReached(charEntity:Entity, doorEntity:Entity, destination:String = null) : void
      {
         var black:Sprite = null;
         var doorData:DoorData = doorEntity.get(Door).data;
         if(networkAdsInitialized && doorData.destinationSceneOld)
         {
            trace("NetworkAds: skipped ad scene");
            if(networkAdAvailable)
            {
               trace("NetworkAds: attempt to display ad");
               Supersonic.instance.showInterstitial();
               sceneAfterAd.destinationScene = doorData.destinationScene;
               sceneAfterAd.destinationSceneX = doorData.destinationSceneX;
               sceneAfterAd.destinationSceneY = doorData.destinationSceneY;
               sceneAfterAd.destinationSceneDirection = doorData.destinationSceneDirection;
               doorData.destinationScene = null;
               black = shellApi.sceneManager.currentScene.screenEffects.createBox(shellApi.viewportWidth,shellApi.viewportHeight);
               shellApi.sceneManager.currentScene.overlayContainer.addChild(black);
            }
            else
            {
               trace("NetworkAds: can\'t show ad because it\'s not available");
            }
         }
         else
         {
            super.doorReached(charEntity,doorEntity,destination);
         }
      }
      
      override public function updateAdData(dataArray:Vector.<AdData>) : void
      {
         var adData:AdData = null;
         var dlcData:DLCContentData = null;
         var checkSumArray:Array = null;
         var checkSum:String = null;
         var questName:String = null;
         var networkPrefix:String = "http://" + shellApi.siteProxy.fileHost + "/zipfiles/ads/";
         var dlcManager:DLCManager = shellApi.dlcManager;
         var i:int = 0;
         var hasBillboard:Boolean = false;
         i;
         while(i < dataArray.length)
         {
            adData = dataArray[i];
            if(adData.campaign_type == "Billboard")
            {
               hasBillboard = true;
            }
            if(adData.campaign_type.indexOf("Home Mobile Carousel") != -1)
            {
               makeAdDataCampaignsActive(adData);
            }
            else
            {
               checkSum = "checksum0";
               if(adData.campaign_file1)
               {
                  checkSumArray = adData.campaign_file1.split(",");
                  if(checkSumArray.length > 0)
                  {
                     checkSum = checkSumArray[0];
                  }
               }
               else
               {
                  checkSumArray = null;
               }
               trace("AdManagerMobile :: updateAdData :: for campaign: " + adData.campaign_name + ", checksum: " + checkSum);
               if(!AppConfig.ignoreDLC)
               {
                  dlcData = dlcManager.createDLCData(adData.campaign_name,[adData.campaign_name],"remoteCompressed",DLCManager.TYPE_SECONDARY_CONTENT,networkPrefix,this);
                  dlcData.validatorDelegate = this;
                  dlcManager.updateCheckSum(adData.campaign_name,checkSum,dlcData);
                  questName = AdUtils.convertNameToQuest(adData.campaign_name);
                  if(adData.campaign_name != questName)
                  {
                     checkSum = "checksum0";
                     if(checkSumArray && checkSumArray.length >= 2)
                     {
                        checkSum = checkSumArray[1];
                     }
                     trace("AdManagerMobile :: updateAdData : for quest: " + questName + ", checksum: " + checkSum);
                     dlcData = dlcManager.createDLCData(questName,[questName],"remoteCompressed",DLCManager.TYPE_PRIMARY_CONTENT,networkPrefix,this);
                     dlcData.validatorDelegate = this;
                     dlcManager.updateCheckSum(questName,checkSum,dlcData);
                  }
                  if(!dlcManager.blockInvalidContent(adData.campaign_name))
                  {
                     _cmsCampaigns.push(adData);
                  }
                  else
                  {
                     trace(this," :: updateAdData : block invalid campaign: " + adData.campaign_name);
                  }
               }
               else
               {
                  makeAdDataCampaignsActive(adData);
               }
            }
            i++;
         }
         trace(this," :: updateAdData : adding " + dataArray.length + " more campaigns. Total:" + _cmsCampaigns.length);
      }
      
      public function getMMQs() : Array
      {
         var mmq:AdData = null;
         var count:int = 0;
         var arr:Array = [];
         for each(var type:String in AdvertisingConstants.MMQ_LIST)
         {
            count++;
            mmq = getAdData(type,false);
            if(mmq)
            {
               arr.push(mmq.campaign_name);
               trace("AdManagerMobile :: MMQ: slot: " + count + ", campaign name: " + mmq.campaign_name);
            }
         }
         return arr;
      }
      
      public function loadQuestInterior() : void
      {
         var questInteriorClass:Class = ClassUtils.getClassByName("game.scenes.custom.questInterior.QuestInterior");
         shellApi.islandManager.loadScene(questInteriorClass);
      }
      
      public function validateContent(dlcData:DLCContentData, onComplete:Function) : void
      {
         if(dlcData)
         {
            trace("AdManager: validating ad zip for " + dlcData.contentId);
            new AdZipValidator(shellApi,dlcData,onComplete);
         }
         else
         {
            trace("Error :: AdManager: validateAdZip : dlcData was not sent.");
            if(onComplete != null)
            {
               onComplete(null);
            }
         }
      }
      
      public function deleteCampaign(campaignName:String) : void
      {
         var i:int = 0;
         var ad:AdData = null;
         trace("AdManager: deleting campaign " + campaignName);
         for(i = _cmsCampaigns.length - 1; i != -1; )
         {
            ad = _cmsCampaigns[i];
            if(ad.campaign_name == campaignName)
            {
               _cmsCampaigns.splice(i,1);
            }
            i--;
         }
      }
   }
}

