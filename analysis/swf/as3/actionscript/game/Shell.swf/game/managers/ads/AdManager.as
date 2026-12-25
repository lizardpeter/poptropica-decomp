package game.managers.ads
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import com.poptropica.interfaces.IPlatform;
   import com.poptropica.platformSpecific.android.AmazonPlatform;
   import com.poptropica.platformSpecific.android.AndroidPlatform;
   import com.poptropica.platformSpecific.ios.IosPlatform;
   import engine.Manager;
   import engine.ShellApi;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.system.Capabilities;
   import flash.utils.Dictionary;
   import game.adparts.AdNpcFriend;
   import game.components.hit.Door;
   import game.components.ui.CardItem;
   import game.data.ParamData;
   import game.data.ParamList;
   import game.data.ads.AdData;
   import game.data.ads.AdParser;
   import game.data.ads.AdSettingsData;
   import game.data.ads.CampaignData;
   import game.data.ads.PlayerContext;
   import game.data.comm.PopResponse;
   import game.data.ui.card.CardAction;
   import game.data.ui.card.CardButtonData;
   import game.data.ui.card.CardItemData;
   import game.managers.ProfileManager;
   import game.managers.SceneManager;
   import game.managers.interfaces.IAdManager;
   import game.proxy.DataStoreProxyPop;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.proxy.PopDataStoreRequest;
   import game.proxy.browser.AdProxyUtils;
   import game.scene.template.MiniGameGroup;
   import game.scene.template.PhotoBoothGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.SceneUIGroup;
   import game.scene.template.ads.AdBaseGroup;
   import game.scene.template.ads.AdSceneGroup;
   import game.scene.template.ads.AdVendorCartGroup;
   import game.ui.popup.LeavingPopBumper;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   import game.util.ProxyUtils;
   import game.util.SceneUtil;
   import game.utils.AdUtils;
   import org.osflash.signals.Signal;
   
   public class AdManager extends Manager implements IAdManager
   {
      
      private var _cmsCompleteSignal:Signal = new Signal();
      
      private var _adTypes:Array;
      
      private var _activityTimer:ActivityTimer;
      
      private var _activeCampaigns:Dictionary;
      
      private var _isInteriorScene:Boolean = false;
      
      private var _wasInteriorScene:Boolean = false;
      
      private var _campaignWithTimer:String;
      
      private var _shortIslandMain:Boolean = false;
      
      private var _allowRemainingAds:Array = [];
      
      private var _adsLoaded:Array = [];
      
      private var _npcFriend:AdNpcFriend;
      
      private var _adsReadyCallback:Function;
      
      private var _totalSceneAds:int;
      
      private var _sceneAdCounter:int;
      
      private var _carouselDelay:int = 10;
      
      private var _bumperDelay:Number = 3;
      
      private var _brandingDelay:Number = 15;
      
      private var _returnToInterior:Boolean = false;
      
      private var _wonQuest:Boolean = false;
      
      private var _questSuffix:String = "";
      
      private var _entranceScene:String;
      
      private var _entranceSceneX:int;
      
      private var _entranceSceneY:int;
      
      private var _entranceSceneDirection:String;
      
      protected var _offMain:Boolean = true;
      
      protected var _sceneType:String;
      
      protected var _swappable:Boolean = false;
      
      protected var _defaultOffMain:Boolean = true;
      
      protected var _allowSwapBillboard:Boolean = false;
      
      protected var _as2Island:String;
      
      protected var _lastIsland:String;
      
      protected var _cmsCampaigns:Vector.<AdData>;
      
      protected var _currentCampaignName:String = "";
      
      protected var _campaignStreetType:String = "";
      
      protected var _adSettings:AdSettingsData;
      
      protected var _mainStreetType:String = "Main Street";
      
      protected var _billboardType:String = "Billboard";
      
      protected var _autocardType:String = "AutoCard";
      
      protected var _npcFriendType:String = "NPC Friend";
      
      protected var _vendorCartType:String = "Vendor Cart";
      
      protected var _photoBoothType:String = "Web Photo Booth";
      
      protected var _miniGameType:String = "Web Mini Game";
      
      protected var _carouselType:String = "Home Web Carousel";
      
      public function AdManager()
      {
         super();
      }
      
      public static function visitSponsorSite(shellApi:ShellApi, campaignName:String, triggerSponsor:Function, cardItem:CardItem = null, cardAction:CardAction = null) : void
      {
         var scene:Scene = null;
         var sceneUIGroup:SceneUIGroup = null;
         var popupGroup:Group = null;
         var bumper:Boolean = false;
         if(AppConfig.mobile)
         {
            if(cardAction && String(cardAction.params.byId("urlId")).substr(0,6) == "pop://")
            {
               bumper = false;
            }
            else
            {
               bumper = true;
            }
         }
         if(bumper)
         {
            scene = shellApi.sceneManager.currentScene;
            if(!shellApi.networkAvailable())
            {
               sceneUIGroup = scene.groupManager.getGroupById("ui") as SceneUIGroup;
               sceneUIGroup.askForConfirmation("You must be connected to the internet to continue.",sceneUIGroup.removeConfirm,sceneUIGroup.removeConfirm);
               return;
            }
            if(scene.getGroupById("LeavingPopBumper") == null)
            {
               popupGroup = scene.addChildGroup(new LeavingPopBumper(triggerSponsor,campaignName,cardItem,cardAction));
               popupGroup["init"](scene.overlayContainer);
            }
         }
         else if(cardItem)
         {
            triggerSponsor(cardItem,cardAction);
         }
         else
         {
            triggerSponsor();
         }
      }
      
      public function init(adTypes:Array) : void
      {
         trace("AdManager: init : ads are served from: " + (shellApi.siteProxy as DataStoreProxyPop).gameHost);
         _adTypes = adTypes != null ? adTypes : [];
         _activeCampaigns = new Dictionary(true);
         _cmsCampaigns = new Vector.<AdData>();
         _allowSwapBillboard = false;
         _activityTimer = new ActivityTimer();
         shellApi.injector.injectInto(_activityTimer);
         shellApi.sceneManager.sceneLoaded.add(handleSceneLoaded);
      }
      
      public function gotAdSettingsXML(xml:XML) : void
      {
         trace("AdManager: ad settings: " + xml);
         _adSettings = AdSettingsData.parse(xml);
         if(AppConfig.mobile)
         {
            _allowSwapBillboard = _adSettings.forceMSinBBMobile;
         }
         else
         {
            _allowSwapBillboard = _adSettings.forceMSinBB;
         }
         _carouselDelay = _adSettings.carouselDelay;
         _bumperDelay = _adSettings.bumperDelay;
         trace(_adSettings.brandingDelay);
         _brandingDelay = _adSettings.brandingDelay;
      }
      
      public function prepSceneForAds(scene:Scene) : void
      {
         var vScene:String = null;
         AdUtils.clearBrandingTimers();
         _wasInteriorScene = _isInteriorScene;
         _campaignStreetType = "";
         _isInteriorScene = false;
         _shortIslandMain = false;
         _offMain = true;
         _currentCampaignName = "";
         _allowRemainingAds = [];
         _adsLoaded = [];
         var initFriend:Boolean = false;
         _sceneType = AdUtils.getSceneType(scene);
         trace(this,":: prepSceneForAds : scene: " + scene + " of scene type: " + _sceneType);
         switch(_sceneType)
         {
            case "shortmain":
               _offMain = false;
               _shortIslandMain = true;
               break;
            case "adinterior":
               _isInteriorScene = true;
               initFriend = true;
               break;
            case "mainstreet":
               _offMain = false;
               _campaignStreetType = _mainStreetType;
               initFriend = true;
               break;
            case "billboard":
               _campaignStreetType = _billboardType;
               initFriend = true;
         }
         if(initFriend)
         {
            _npcFriend = new AdNpcFriend();
            _npcFriend.init(PlatformerGameScene(scene),shellApi);
         }
         else
         {
            _npcFriend = null;
         }
         scene.ready.addOnce(setupNPCFriend);
         _defaultOffMain = _offMain;
         _swappable = false;
         try
         {
            vScene = ClassUtils.getNameByObject((shellApi.getManager(SceneManager) as SceneManager).currentScene);
            if(DataUtils.validString(vScene))
            {
               if(vScene.indexOf("::AdMixed") != -1)
               {
                  _defaultOffMain = false;
                  _swappable = true;
               }
               else if(vScene.indexOf("::AdStreet") != -1 || vScene.indexOf("::AdGround") != -1 || vScene.indexOf("::AdDeadEnd") != -1)
               {
                  _defaultOffMain = true;
                  _swappable = true;
               }
            }
         }
         catch(error:Error)
         {
            trace(this," :: ERROR :: prepSceneForAds : issue retrieving current Scene, error: " + error.message);
         }
      }
      
      private function setupNPCFriend(group:Group) : void
      {
         var npcSupported:Boolean = _adTypes.indexOf(_npcFriendType) != -1;
         if(_npcFriend)
         {
            _npcFriend.setup(npcSupported,_npcFriendType);
         }
      }
      
      protected function handleSceneLoaded(scene:Group) : void
      {
         var sceneAdGroup:AdSceneGroup = null;
         if(shellApi.island == "photoBoothIsland")
         {
            return;
         }
         if(!_isInteriorScene)
         {
            sceneAdGroup = scene.getGroupById("AdSceneGroup") as AdSceneGroup;
            if(sceneAdGroup != null)
            {
               if(_campaignWithTimer != _currentCampaignName || sceneAdGroup.hasCustomDoor)
               {
                  endActivityTimer();
               }
            }
            else
            {
               endActivityTimer();
            }
         }
         else
         {
            _returnToInterior = false;
         }
         if(!_offMain)
         {
            testAutoCard();
         }
      }
      
      public function checkAdScene(scene:Scene, callback:Function) : Boolean
      {
         var hasAds:Boolean = false;
         _totalSceneAds = 0;
         _sceneAdCounter = 0;
         _adsReadyCallback = callback;
         if(!_isInteriorScene)
         {
            if(_sceneType == "mainstreet" || _sceneType == "billboard")
            {
               if(createAdGroup(scene))
               {
                  _totalSceneAds++;
                  hasAds = true;
               }
               if(_sceneType == "mainstreet")
               {
                  if(createVendorCartGroup(scene))
                  {
                     _totalSceneAds++;
                     hasAds = true;
                  }
                  if(createPhotoBoothGroup(scene))
                  {
                     _totalSceneAds++;
                     hasAds = true;
                  }
                  if(createMiniGameGroup(scene))
                  {
                     _totalSceneAds++;
                     hasAds = true;
                  }
               }
            }
         }
         return hasAds;
      }
      
      protected function createAdGroup(scene:Scene) : Boolean
      {
         var adGroup:AdSceneGroup = new AdSceneGroup(null,this);
         var hasAd:Boolean = adGroup.prepAdGroup(PlatformerGameScene(scene));
         if(hasAd)
         {
            trace("AdManager :: createAdGroup : adding AdGroup to scene: " + scene);
            scene.addChildGroup(adGroup);
            adGroup.ready.addOnce(adsReady);
            scene.ready.addOnce(adGroup.processNPCs);
         }
         return hasAd;
      }
      
      protected function createVendorCartGroup(scene:Scene) : Boolean
      {
         var vcGroup:AdVendorCartGroup = new AdVendorCartGroup(null,this);
         var hasAd:Boolean = vcGroup.prepAdGroup(PlatformerGameScene(scene));
         if(hasAd)
         {
            trace("AdManager :: createVendorCartGroup : adding AdVendorCart group to scene: " + scene);
            scene.addChildGroup(vcGroup);
            vcGroup.ready.addOnce(adsReady);
         }
         return hasAd;
      }
      
      protected function createPhotoBoothGroup(scene:Scene) : Boolean
      {
         var pbGroup:PhotoBoothGroup = new PhotoBoothGroup(null,this);
         var hasAd:Boolean = pbGroup.prepAdGroup(PlatformerGameScene(scene));
         if(hasAd)
         {
            trace("AdManager :: createPhotoBoothGroup : adding PhotoBooth group to scene: " + scene);
            scene.addChildGroup(pbGroup);
            pbGroup.ready.addOnce(adsReady);
         }
         return hasAd;
      }
      
      protected function createMiniGameGroup(scene:Scene) : Boolean
      {
         var mgGroup:MiniGameGroup = new MiniGameGroup(null,this);
         var hasAd:Boolean = mgGroup.prepAdGroup(PlatformerGameScene(scene));
         if(hasAd)
         {
            trace("AdManager :: createMiniGameGroup : adding MiniGame group to scene: " + scene);
            scene.addChildGroup(mgGroup);
            mgGroup.ready.addOnce(adsReady);
         }
         return hasAd;
      }
      
      private function adsReady(adGroup:AdBaseGroup) : void
      {
         if(_totalSceneAds == 0)
         {
            _adsReadyCallback();
         }
         else
         {
            _sceneAdCounter++;
            trace("AdManager: ad groups completed: " + _sceneAdCounter + " of " + _totalSceneAds);
            if(_sceneAdCounter == _totalSceneAds)
            {
               _adsReadyCallback();
            }
         }
      }
      
      public function getCampaignsForIsland(island:String, types:Array, complete:Function) : void
      {
         var requiredAdTypes:Array = null;
         var adData:AdData = null;
         var typeIndex:int = 0;
         var i:int = 0;
         if(types == null)
         {
            types = _adTypes;
         }
         if(island == "Hub")
         {
            types.push(_carouselType);
         }
         trace("AdManager :: getCampaignsForIsland : Get campaigns: island: " + island + ", types: " + types);
         if(AdUtils.isRealIsland(island))
         {
            _lastIsland = island;
            track("AdInventory","AdSpotPresented",_autocardType,island);
         }
         _as2Island = ProxyUtils.convertIslandToAS2Format(island);
         if(AppConfig.mobile && !shellApi.networkAvailable() && !AppConfig.debug)
         {
            trace("AdManager :: getCampaignsForIsland : CMS not available for mobile");
            complete();
         }
         else
         {
            requiredAdTypes = types.concat();
            i = _cmsCampaigns.length - 1;
            while(i > -1)
            {
               adData = _cmsCampaigns[i];
               if(adData.island == _as2Island)
               {
                  typeIndex = requiredAdTypes.indexOf(adData.campaign_type);
                  if(typeIndex != -1)
                  {
                     requiredAdTypes.splice(typeIndex,1);
                     if(requiredAdTypes.length == 0)
                     {
                        complete();
                        return;
                     }
                  }
               }
               i--;
            }
            if(AppConfig.adsFromCMS)
            {
               if(shellApi.networkAvailable())
               {
                  trace("AdManager :: getCampaignsForIsland : Get campaigns: AS2 island: " + _as2Island + ", final types: " + requiredAdTypes);
                  _cmsCompleteSignal.addOnce(complete);
                  pullCampaignsFromCMS(island,requiredAdTypes);
               }
               else
               {
                  trace("AdManager :: getCampaignsForIsland : CMS not available");
                  complete();
               }
            }
            else
            {
               trace("AdManager :: getCampaignsForIsland : using local xml data for testing");
               for each(adData in _cmsCampaigns)
               {
                  adData.island = _as2Island;
               }
               complete();
            }
         }
      }
      
      public function getCampaignFromCMS(island:String, types:Array) : void
      {
         if(!shellApi.networkAvailable())
         {
            trace("AdManager :: getCampaignFromCMS : CMS not available");
         }
         else if(AppConfig.adsFromCMS)
         {
            trace("AdManager: getCampaignFromCMS : get campaigns from CMS for AS3 island: " + island + ", types: " + types);
            _cmsCompleteSignal.removeAll();
            pullCampaignsFromCMS(island,types);
         }
      }
      
      private function pullCampaignsFromCMS(island:String, types:Array) : void
      {
         var cappedCampaigns:Array;
         var age:int;
         var gender:String;
         var playerContext:PlayerContext;
         var req:DataStoreRequest;
         var codeForPlatform:* = function(platform:IPlatform):String
         {
            var platformCode:String = "Other";
            if(Capabilities.playerType == "ActiveX" || Capabilities.playerType == "PlugIn")
            {
               platformCode = "Desktop/Laptop";
            }
            else if(platform is AmazonPlatform)
            {
               platformCode = "Amazon";
            }
            else if(platform is AndroidPlatform)
            {
               platformCode = "AndroidOS";
            }
            else if(platform is IosPlatform)
            {
               platformCode = "iOS";
            }
            return platformCode;
         };
         var islandAS3ForServer:String = ProxyUtils.convertIslandToServerFormat(island);
         if(_as2Island == "Map")
         {
            islandAS3ForServer = "Map";
         }
         trace("AdManager: pullCampaignsFromCMS : pull campaigns for island: " + islandAS3ForServer + " for ad types: " + types);
         cappedCampaigns = AdProxyUtils.getCappedCampaigns(this);
         age = shellApi.profileManager.active.age;
         gender = ProxyUtils.convertGenderToServerFormat(shellApi.profileManager.active.gender);
         playerContext = new PlayerContext(age,gender,islandAS3ForServer,types,cappedCampaigns);
         req = PopDataStoreRequest.playerCampaignsRequest(playerContext);
         req.requestData.playerContext.platform = codeForPlatform(shellApi.platform);
         req.requestTimeoutMillis = 5000;
         (shellApi.siteProxy as IDataStore2).call(req,getCampaignsCallback);
      }
      
      private function getCampaignsCallback(response:PopResponse) : void
      {
         var parser:AdParser = null;
         var dataArray:Vector.<AdData> = undefined;
         if(!response.succeeded)
         {
            if(response.error == null)
            {
               trace("Error :: AdManager :: getCampaignsCallback : null response (ignored)");
               return;
            }
            trace("Error :: AdManager :: getCampaignsCallback : " + response);
            _cmsCompleteSignal.dispatch();
         }
         else if(response.data.on_main && response.data.off_main)
         {
            trace("AdManager : getCampaignsCallback : success");
            parser = new AdParser();
            dataArray = parser.parseAMFPHP(response.data,_as2Island);
            updateAdData(dataArray);
            _cmsCompleteSignal.dispatch();
         }
         else
         {
            trace("Error :: AdManager :: getCampaignsCallback : on_main and off_main objects missing.");
            _cmsCompleteSignal.dispatch();
         }
      }
      
      public function updateAdData(dataArray:Vector.<AdData>) : void
      {
         for each(var adData:AdData in dataArray)
         {
            makeAdDataCampaignsActive(adData);
         }
         trace("AdManager: adding " + dataArray.length + " more campaigns. Total:" + _cmsCampaigns.length);
         AdProxyUtils.saveCampaignsToLSO(dataArray);
      }
      
      public function makeAdDataCampaignsActive(adData:AdData) : void
      {
         var campaignData:CampaignData = null;
         var path:String = null;
         removeAdData(adData.island,adData.campaign_type,adData.offMain);
         _cmsCampaigns.push(adData);
         trace("AdManager: adding campaign: " + adData.campaign_name);
         switch(adData.campaign_type)
         {
            case "Wrapper":
            case "NPC Friend":
            case "Mobile NPC Friend":
            case "Photo Booth Interior":
            case "Web Map Ad 1":
            case "Web Map Ad 2":
            case "Web Map Ad 3":
               break;
            default:
               if(adData.campaign_type.indexOf("Carousel") != -1)
               {
                  return;
               }
               var campaignsForAdData:Array = [adData.campaign_name];
               if(adData.campaign_type.indexOf("AutoCard") != -1)
               {
                  campaignsForAdData = AdUtils.parseURLs(adData.campaign_name);
               }
               for each(var campaignName:String in campaignsForAdData)
               {
                  if(campaignName)
                  {
                     if(getActiveCampaign(campaignName) == null)
                     {
                        trace("AdManager: loading campaign.xml for " + campaignName);
                        campaignData = new CampaignData();
                        campaignData.campaignId = campaignName;
                        addActiveCampaign(campaignData);
                        path = "limited/" + campaignName + "/campaign.xml";
                        shellApi.loadFile(shellApi.dataPrefix + path,campaignData.parse);
                     }
                  }
                  else
                  {
                     trace("AdManager: Error: null campaign name for ad type: " + adData.campaign_type);
                  }
               }
               return;
         }
      }
      
      public function doorReached(charEntity:Entity, doorEntity:Entity, destination:String = null) : void
      {
         var door:Door = doorEntity.get(Door);
         if(door.data.destinationScene.indexOf("Global") != -1)
         {
            AdProxyUtils.saveOriginatingScene(shellApi);
            startActivityTimer();
         }
         var dest:Array = door.data.destinationScene.split("|");
         door.data.destinationScene = dest[0];
         if(door.data.destinationScene == "previousScene" && _entranceScene)
         {
            door.data.destinationScene = _entranceScene;
            door.data.destinationSceneX = _entranceSceneX;
            door.data.destinationSceneY = _entranceSceneY;
            door.data.destinationSceneDirection = _entranceSceneDirection;
            _entranceScene = null;
         }
      }
      
      public function saveSceneForEntrance() : void
      {
         var scene:Scene = shellApi.sceneManager.currentScene;
         trace(this," :: saveSceneForEntrance : current scene: " + scene);
         _entranceScene = ClassUtils.getNameByObject(scene);
         var position:Point = EntityUtils.getPosition(shellApi.player);
         if(position != null)
         {
            _entranceSceneX = position.x;
            _entranceSceneY = position.y;
            _entranceSceneDirection = shellApi.player.get(Spatial).scaleX > 0 ? "left" : "right";
         }
      }
      
      public function cardApplyCampaign(cardData:CardItemData, callBack:Function = null) : void
      {
         var buttonData:CardButtonData = null;
         var cardAction:CardAction = null;
         var i:int = 0;
         var j:int = 0;
         var campaignData:CampaignData = null;
         var paramData:ParamData = null;
         var param:ParamData = null;
         var path:String = null;
         switch(cardData.type)
         {
            case "store":
               for(i = 0; i < cardData.buttonData.length; )
               {
                  buttonData = cardData.buttonData[i];
                  for(j = 0; j < buttonData.actions.length; )
                  {
                     cardAction = buttonData.actions[j];
                     if(DataUtils.validString(cardAction.tracking))
                     {
                        buttonData.actions.push(createAdTrackingAction(cardAction,cardAction.type));
                        j++;
                     }
                     j++;
                  }
                  i++;
               }
               if(Boolean(callBack))
               {
                  callBack();
               }
               return;
            case "custom":
               campaignData = getActiveCampaign(cardData.campaignId);
               if(campaignData)
               {
                  cardData.campaignData = campaignData;
                  for(i = 0; i < cardData.buttonData.length; )
                  {
                     buttonData = cardData.buttonData[i];
                     for(j = 0; j < buttonData.actions.length; )
                     {
                        cardAction = buttonData.actions[j];
                        if(cardAction.type == "gotoUrl")
                        {
                           paramData = cardAction.params.getParamId("urlId");
                           if(paramData == null)
                           {
                              paramData = cardAction.params.getParamByIndex(0);
                           }
                           if(paramData)
                           {
                              paramData.value = DataUtils.getString(campaignData.clickUrls.byId(paramData.value));
                           }
                           param = new ParamData();
                           param.id = "eventtype";
                           if(cardAction.params.getParamId("useClickedForTracking"))
                           {
                              param.value = "Clicked";
                           }
                           else
                           {
                              param.value = "ClickToSponsor";
                           }
                           cardAction.params.push(param);
                           param = new ParamData();
                           param.id = "choice";
                           param.value = cardAction.tracking;
                           cardAction.params.push(param);
                        }
                        else if(DataUtils.validString(cardAction.tracking))
                        {
                           buttonData.actions.push(createAdTrackingAction(cardAction));
                           j++;
                        }
                        j++;
                     }
                     i++;
                  }
                  if(Boolean(callBack))
                  {
                     callBack();
                  }
               }
               else if(cardData.campaignId)
               {
                  trace("AdManager: " + cardData.campaignId + " campaign data is not available. Loading campaign.xml file.");
                  path = "limited/" + cardData.campaignId + "/campaign.xml";
                  shellApi.loadFile(shellApi.dataPrefix + path,Command.create(gotCampaignCardXML,cardData,callBack));
               }
               else
               {
                  trace("AdManager: Error: campaign name is null for card " + cardData.id);
               }
               return;
            default:
               trace("AdManager: card is not a store or campaign card!");
               if(Boolean(callBack))
               {
                  callBack();
               }
               return;
         }
      }
      
      private function gotCampaignCardXML(xml:XML, cardData:CardItemData, callBack:Function = null) : void
      {
         var campaignData:CampaignData = null;
         if(xml != null && xml != "")
         {
            campaignData = new CampaignData(xml);
            campaignData.campaignId = cardData.campaignId;
            addActiveCampaign(campaignData);
            trace("AdManager: xml loaded for card: created campaign for " + cardData.campaignId);
            cardApplyCampaign(cardData);
         }
         else
         {
            trace("AdManager: failed to create campaign for " + cardData.campaignId);
         }
         if(Boolean(callBack))
         {
            callBack();
         }
      }
      
      private function createAdTrackingAction(seedAction:CardAction, eventType:String = null) : CardAction
      {
         var trackingAction:CardAction = new CardAction();
         trackingAction.type = "track";
         trackingAction.params = new ParamList();
         if(eventType == null)
         {
            var _loc5_:String = seedAction.type;
            if("openVideoPopup" !== _loc5_)
            {
               eventType = "Clicked";
            }
            else
            {
               eventType = "OpenedPopup";
            }
         }
         var param:ParamData = new ParamData();
         param.id = "eventtype";
         param.value = eventType;
         trackingAction.params.push(param);
         param = new ParamData();
         param.id = "choice";
         param.value = seedAction.tracking;
         trackingAction.params.push(param);
         return trackingAction;
      }
      
      public function trackCardCollected(cardItem:CardItem) : void
      {
         var impressions:String = null;
         if(cardItem == null || cardItem.cardData == null || cardItem.cardData.campaignData == null)
         {
            trace("Error :: AdManager : trackCardCollected : CardItem or CardData is null, most likely due to card XML not being found.");
         }
         else
         {
            track(cardItem.cardData.campaignId,"ObjectCollected",cardItem.cardData.name,cardItem.cardData.id);
            if(cardItem.cardData.campaignData.impressionUrls != null)
            {
               impressions = cardItem.cardData.campaignData.impressionUrls.byIndex(0);
               if(impressions != null)
               {
                  AdUtils.sendTrackingPixels(shellApi,impressions);
               }
            }
         }
      }
      
      public function trackCampaign(event:String, choice:String = null, subChoice:String = null) : void
      {
         var url:String = null;
         track(_currentCampaignName,event,choice,subChoice);
         if(!AppConfig.mobile && event == "AdImpression" && choice == "Main Street")
         {
            url = "//www.googleadservices.com/pagead/conversion/1071789230/?label=EU3qCM6mg2UQrumI_wM&amp;guid=ON&amp;script=0";
            AdUtils.sendTrackingPixels(shellApi,url);
            track("MainStreetConversion","MainStreetConversion",shellApi.island);
         }
      }
      
      public function track(campaignName:String, event:String, choice:String = null, subChoice:String = null, numValLabel:String = null, numVal:Number = NaN, count:String = null) : void
      {
         var suffix:String = null;
         var unbranded:Boolean = false;
         var adData:AdData = null;
         if(campaignName == "AdInventory" && choice.indexOf("AutoCard") == -1)
         {
            subChoice = shellApi.island;
         }
         if(campaignName != "AdInventory" && campaignName.indexOf("|") == -1)
         {
            unbranded = false;
            adData = getAdDataByCampaign(campaignName);
            if(adData)
            {
               suffix = adData.suffix;
               unbranded = adData.unbranded;
            }
            if(!suffix || suffix == "")
            {
               if(AppConfig.mobile)
               {
                  suffix = "Mobile";
               }
               else
               {
                  suffix = "Web";
               }
            }
            if(unbranded)
            {
               campaignName += "Unbranded";
            }
            campaignName += "|" + suffix;
         }
         if(choice == null)
         {
            choice = "";
         }
         if(subChoice == null)
         {
            subChoice = "";
         }
         var vPair:String = "";
         if(numValLabel != null)
         {
            vPair = ", " + numValLabel + "=" + numVal;
         }
         if(_isInteriorScene)
         {
            campaignName = AdUtils.convertNameToQuest(campaignName);
         }
         var tracking:String = "AdManager.trackCampaign: campaign: " + campaignName + ", event: " + event + ", choice: " + choice + ", subchoice: " + subChoice + vPair;
         trace(tracking);
         if(ExternalInterface.available)
         {
            ExternalInterface.call("dbug",tracking);
         }
         shellApi.track(event,choice,subChoice,campaignName,numValLabel,numVal,count);
      }
      
      public function startActivityTimer(isInterior:Boolean = false) : void
      {
         trace("AdManager campaign started: " + _currentCampaignName);
         _campaignWithTimer = _currentCampaignName;
         _activityTimer.initialize(_currentCampaignName);
         if(!AppConfig.mobile)
         {
            _activityTimer.addScene("AS3Scene");
         }
      }
      
      private function endActivityTimer() : void
      {
         _campaignWithTimer = null;
         trace("AdManager campaign cleared");
         _activityTimer.initialize("");
      }
      
      protected function testAutoCard() : void
      {
         if(_adTypes.indexOf(_autocardType) != -1)
         {
            SceneUtil.delay(shellApi.sceneManager.currentScene,1,awardAutoCards);
         }
      }
      
      private function awardAutoCards() : void
      {
         var cards:String = null;
         var cardsArr:Array = null;
         var campaigns:Array = null;
         var numCards:int = 0;
         var i:int = 0;
         var adData:AdData = getAdData(_autocardType,_offMain,true);
         if(adData != null)
         {
            if(AppConfig.mobile)
            {
               cards = adData.campaign_file2;
            }
            else
            {
               cards = adData.campaign_file1;
            }
            cardsArr = AdUtils.parseURLs(cards);
            trace("AdManager: award autocards: " + cardsArr);
            campaigns = AdUtils.parseURLs(adData.campaign_name);
            numCards = int(cardsArr.length);
            for(i = 0; i != numCards; )
            {
               if(!shellApi.checkHasItem(cardsArr[i],"custom"))
               {
                  track(campaigns[i],"AdImpression","AutoCard");
               }
               shellApi.getItem(cardsArr[i],"custom",true);
               i++;
            }
         }
      }
      
      public function getAdData(adType:String, offMain:Boolean = false, saveToLSO:Boolean = false, island:String = null) : AdData
      {
         var i:int = 0;
         var ad:AdData = null;
         var overCapCount:int = 0;
         var frequencyCapGroup:int = 0;
         if(island == null)
         {
            island = _as2Island;
         }
         if(island)
         {
            trace("AdManager: getting campaign for type: " + adType + ", offMain: " + offMain + ", island: " + island);
            for(i = _cmsCampaigns.length - 1; i != -1; )
            {
               ad = _cmsCampaigns[i];
               if(ad.island == island && ad.campaign_type == adType && ad.offMain == offMain)
               {
                  if(saveToLSO)
                  {
                     _adsLoaded.push(ad.campaign_name);
                     overCapCount = AdProxyUtils.saveCampaignToLSO(ad,island,this);
                     trace("AdManager: " + ad.campaign_name + " campaign is over frequency cap count by " + overCapCount);
                     if(overCapCount >= 0)
                     {
                        frequencyCapGroup = ad.campaign_cap_group;
                        if(frequencyCapGroup == 0)
                        {
                           if(overCapCount > 0)
                           {
                              trace("AdManager: suppressing ad because frequency cap exceeded");
                              return null;
                           }
                        }
                        else if(overCapCount == 0)
                        {
                           trace("AdManager: campaign group has just reached its frequency cap: " + frequencyCapGroup);
                        }
                        else
                        {
                           if(_allowRemainingAds.indexOf(frequencyCapGroup) == -1)
                           {
                              trace("AdManager: suppressing group ad because frequency cap reached");
                              return null;
                           }
                           trace("AdManager: displaying subsequent group ad because frequency cap was reached on this scene");
                        }
                        removeAdData(island,adType,offMain);
                        removeAdDataByName(ad.campaign_name);
                     }
                     if(adType == _mainStreetType && island != "Custom")
                     {
                        AdProxyUtils.saveCampaignToCustomIsland(ad.campaign_name);
                     }
                     return ad;
                  }
                  return ad;
               }
               i--;
            }
         }
         trace("AdManager: campaign not found for " + adType);
         return null;
      }
      
      public function getAdDataByCampaign(campaignName:String) : AdData
      {
         var i:int = 0;
         var ad:AdData = null;
         for(i = _cmsCampaigns.length - 1; i != -1; )
         {
            ad = _cmsCampaigns[i];
            if(ad.campaign_name == campaignName)
            {
               return ad;
            }
            i--;
         }
         trace("AdManager: getAdDataByCampaign: campaign not found for " + campaignName);
         return null;
      }
      
      public function getCurrentAdData() : AdData
      {
         var i:int = 0;
         var adData:AdData = null;
         for(i = _cmsCampaigns.length - 1; i != -1; )
         {
            adData = _cmsCampaigns[i];
            if(adData.campaign_name == _currentCampaignName)
            {
               return adData;
            }
            i--;
         }
         return null;
      }
      
      public function removeAdData(island:String, adType:String, offMain:Boolean) : void
      {
         var i:int = 0;
         var adData:AdData = null;
         for(i = _cmsCampaigns.length - 1; i != -1; )
         {
            adData = _cmsCampaigns[i];
            if(adData.island == island && adData.campaign_type == adType && adData.offMain == offMain)
            {
               trace("AdManager: deleting campaign for island: " + island + " type: " + adType + " offMain: " + offMain);
               _cmsCampaigns.splice(i,1);
            }
            i--;
         }
      }
      
      public function removeAdDataByName(campaignName:String) : void
      {
         var i:int = 0;
         var adData:AdData = null;
         for(i = _cmsCampaigns.length - 1; i != -1; )
         {
            adData = _cmsCampaigns[i];
            if(adData.campaign_name == campaignName && adData.type != "capped")
            {
               trace("AdManager: deleting campaign: " + campaignName);
               _cmsCampaigns.splice(i,1);
            }
            i--;
         }
      }
      
      public function removeAdDataByIsland(island:String) : void
      {
         var i:int = 0;
         var ad:AdData = null;
         trace("AdManager: deleting campaigns for island: " + island);
         for(i = _cmsCampaigns.length - 1; i != -1; )
         {
            ad = _cmsCampaigns[i];
            if(ad.island == island)
            {
               _cmsCampaigns.splice(i,1);
            }
            i--;
         }
      }
      
      public function getCarouselSlot(num:int) : AdData
      {
         return getAdData(_carouselType + " " + num,false);
      }
      
      public function convertSceneType(sceneType:String) : String
      {
         if(_allowSwapBillboard && sceneType == "billboard")
         {
            sceneType = "mainstreet";
         }
         return sceneType;
      }
      
      public function hasBillboard() : Boolean
      {
         if(_allowSwapBillboard)
         {
            return false;
         }
         if(getAdData(_billboardType,true))
         {
            trace("AdManager: Island has " + _billboardType);
            return true;
         }
         return false;
      }
      
      public function hasMainStreetBillboard() : Boolean
      {
         if(getAdData(_billboardType,false))
         {
            trace("AdManager: Island has main street " + _billboardType);
            return true;
         }
         return false;
      }
      
      public function hasMainStreetAd() : Boolean
      {
         var vHasMainStreetAd:Boolean = false;
         if(getAdData(_mainStreetType,false))
         {
            vHasMainStreetAd = true;
         }
         else if(getAdData("Wrapper",false))
         {
            vHasMainStreetAd = true;
         }
         if(vHasMainStreetAd)
         {
            trace("AdManager: Island has main street ad or wrapper");
         }
         return vHasMainStreetAd;
      }
      
      public function AddCampaignCardsToProfile(itemsArray:Array, activeCampaigns:Array) : void
      {
         var itemNum:Number = NaN;
         var profileManager:ProfileManager = super.shellApi.getManager(ProfileManager) as ProfileManager;
         if(profileManager.active.items["custom"] == null)
         {
            profileManager.active.items["custom"] = [];
         }
         for each(var itemId:Object in itemsArray)
         {
            if(activeCampaigns == null || activeCampaigns.indexOf(itemId) != -1)
            {
               itemNum = Number(itemId);
               if(profileManager.active.items["custom"].indexOf(itemNum) == -1)
               {
                  profileManager.inventoryType = "custom";
                  profileManager.active.newInventoryCard = true;
                  profileManager.active.items["custom"].push(itemNum);
               }
            }
         }
      }
      
      public function sendTrackingPixels(trackingPixelURL:String) : void
      {
         AdUtils.sendTrackingPixels(shellApi,trackingPixelURL);
      }
      
      public function visitSponsor(campaignName:String, useBumper:Boolean = false) : void
      {
         var adData:AdData = getAdDataByCampaign(campaignName);
         if(adData && adData.clickURL)
         {
            if(useBumper)
            {
               visitSponsorSite(shellApi,adData.campaign_name,Command.create(triggerSponsorSite,adData));
            }
            else
            {
               triggerSponsorSite(adData);
            }
         }
      }
      
      private function triggerSponsorSite(adData:AdData) : void
      {
         track(adData.campaign_name,"ClickToSponsor",adData.campaign_type);
         AdUtils.openSponsorURL(shellApi,adData.clickURL);
      }
      
      public function get currentCampaignName() : String
      {
         return _currentCampaignName;
      }
      
      public function set currentCampaignName(name:String) : void
      {
         _currentCampaignName = name;
      }
      
      public function get isInterior() : Boolean
      {
         return _isInteriorScene;
      }
      
      public function get wasInterior() : Boolean
      {
         return _wasInteriorScene;
      }
      
      public function get adTypes() : Array
      {
         return _adTypes;
      }
      
      public function get campaignStreetType() : String
      {
         return _campaignStreetType;
      }
      
      public function get mainStreetType() : String
      {
         return _mainStreetType;
      }
      
      public function get billboardType() : String
      {
         return _billboardType;
      }
      
      public function get vendorCartType() : String
      {
         return _vendorCartType;
      }
      
      public function get photoBoothType() : String
      {
         return _photoBoothType;
      }
      
      public function get miniGameType() : String
      {
         return _miniGameType;
      }
      
      public function get offMain() : Boolean
      {
         return _offMain;
      }
      
      public function get defaultOffMain() : Boolean
      {
         return _defaultOffMain;
      }
      
      public function get swappable() : Boolean
      {
         return _swappable;
      }
      
      public function get forceMainStreetAdInBillboardScene() : Boolean
      {
         return _allowSwapBillboard;
      }
      
      public function get allowRemainingAds() : Array
      {
         return _allowRemainingAds;
      }
      
      public function get adsLoaded() : Array
      {
         return _adsLoaded;
      }
      
      public function get carouselDelay() : int
      {
         return _carouselDelay;
      }
      
      public function set returnToInterior(value:Boolean) : void
      {
         _returnToInterior = value;
      }
      
      public function get returnToInterior() : Boolean
      {
         return _returnToInterior;
      }
      
      public function set wonQuest(value:Boolean) : void
      {
         _wonQuest = value;
      }
      
      public function get wonQuest() : Boolean
      {
         return _wonQuest;
      }
      
      public function get bumperDelay() : Number
      {
         return _bumperDelay;
      }
      
      public function get brandingDelay() : Number
      {
         return _brandingDelay;
      }
      
      public function get questSuffix() : String
      {
         return _questSuffix;
      }
      
      public function set questSuffix(suffix:String) : void
      {
         _questSuffix = suffix;
      }
      
      public function addActiveCampaign(campaignData:CampaignData) : void
      {
         _activeCampaigns[campaignData.campaignId] = campaignData;
      }
      
      public function getActiveCampaign(campaignId:String) : CampaignData
      {
         return _activeCampaigns[campaignId];
      }
      
      public function getCustomString(num:int) : String
      {
         if(num > 0 && num < 5)
         {
            return DataUtils.getString(_adSettings["custom" + num]);
         }
         return "";
      }
   }
}

