package game.utils
{
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.net.SharedObject;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import game.data.TimedEvent;
   import game.data.ads.AdvertisingConstants;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.profile.ProfileData;
   import game.managers.ads.AdManager;
   import game.managers.ads.AdManagerBrowser;
   import game.proxy.browser.AdProxyUtils;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.SceneUIGroup;
   import game.scene.template.ads.AdInteriorScene;
   import game.scene.template.ads.AdSceneGroup;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   
   public class AdUtils
   {
      
      public static const QUEST_SUFFIX:String = "Quest";
      
      public static const MOBILE_MAP_QUEST_SUFFIX:String = "MMQ";
      
      public static const MOBILE_BILLBOARD_QUEST_SUFFIX:String = "MBBQ";
      
      public static const MOBILE_MAINSTREET_QUEST_SUFFIX:String = "MMSQ";
      
      private static const BRANDING_INCREMENT:int = 5;
      
      public function AdUtils()
      {
         super();
      }
      
      public static function isRealIsland(island:String) : Boolean
      {
         if(island == null)
         {
            return false;
         }
         return AdvertisingConstants.NON_ISLANDS.indexOf(island.toLowerCase()) == -1;
      }
      
      public static function noAds(group:Group) : Boolean
      {
         var adManager:AdManager = group.shellApi.adManager as AdManager;
         var noAd:Boolean = adManager == null;
         if(!noAd)
         {
            noAd = !adManager.hasBillboard() && !(adManager.forceMainStreetAdInBillboardScene && adManager.hasMainStreetAd());
         }
         return noAd;
      }
      
      public static function getSceneType(group:Group) : String
      {
         var sceneType:String = "default";
         if(group is Scene && Scene(group).sceneData)
         {
            sceneType = Scene(group).sceneData.sceneType;
         }
         return sceneType;
      }
      
      public static function convertNameToQuest(campaignName:String, convertToSuffix:String = "Quest") : String
      {
         if(campaignName.toLowerCase().indexOf("photobooth") != -1)
         {
            campaignName += "Interior";
         }
         else
         {
            campaignName = campaignName.replace("MMQ",convertToSuffix);
            campaignName = campaignName.replace("MBBQ",convertToSuffix);
            campaignName = campaignName.replace("MMSQ",convertToSuffix);
            campaignName = campaignName.replace("Quest",convertToSuffix);
         }
         return campaignName;
      }
      
      public static function getCampaignValue(campaignData:Object, name:String) : String
      {
         var vValue:String = null;
         var vSearchName:String = name;
         if(name != null)
         {
            vValue = campaignData[name];
            if(vValue == null)
            {
               name = name.substr(0,-1);
               vValue = campaignData[name];
            }
            if(vValue == null)
            {
               name += "1";
               vValue = campaignData[name];
            }
         }
         if(vValue == null)
         {
            trace("AdUtils :: Can\'t find value for " + vSearchName);
         }
         return vValue;
      }
      
      public static function getManifestList(manifest:XML, deleteFlag:Boolean = false, exclude:Array = null) : Array
      {
         var name:String = null;
         var assetNodes:XMLList = null;
         var path:String = null;
         var prefix:String = null;
         var extension:String = null;
         var keepFile:Boolean = false;
         var fullPath:String = null;
         var list:Array = [];
         if(manifest == null)
         {
            return list;
         }
         for each(var node:XML in manifest.children())
         {
            name = String(node.name());
            assetNodes = node.children();
            if(assetNodes.numChildren != 0)
            {
               path = DataUtils.getNonNullString(node.attribute("path"));
               prefix = DataUtils.getNonNullString(node.attribute("prefix"));
               extension = DataUtils.getNonNullString(node.attribute("ext"));
               keepFile = DataUtils.getBoolean(node.attribute("keep"));
               if(extension != "")
               {
                  extension = "." + extension;
               }
               if(!(deleteFlag && keepFile))
               {
                  for each(var asset:XML in assetNodes)
                  {
                     fullPath = path + prefix + asset.valueOf() + extension;
                     if(!deleteFlag || fullPath.indexOf("limited") != -1)
                     {
                        if(exclude == null || exclude.indexOf(fullPath) == -1)
                        {
                           list.push(fullPath);
                        }
                     }
                  }
               }
            }
         }
         return list;
      }
      
      public static function openSponsorURL(shellApi:ShellApi, clickURL:String) : void
      {
         var vArray:Array = null;
         var sectName:String = null;
         var islandName:String = null;
         var sceneName:String = null;
         var coords:String = null;
         var sceneClass:Class = null;
         var x:Number = NaN;
         var y:Number = NaN;
         var coordArr:Array = null;
         var sceneUIGroup:SceneUIGroup = null;
         if(clickURL == null || clickURL == "")
         {
            return;
         }
         if(clickURL.indexOf("[RANDOM]") > 0)
         {
            clickURL = clickURL.split("[RANDOM]").join(String(Math.round(Math.random() * 100000000)));
         }
         if(clickURL.substr(0,6) == "pop://")
         {
            vArray = clickURL.substr(6).split("/");
            trace("Open URL: " + clickURL + " length: " + vArray.length);
            if(vArray.length > 1)
            {
               sectName = vArray[0];
               islandName = vArray[1];
               sceneName = vArray[2];
               if(vArray.length > 3)
               {
                  coords = vArray[3];
               }
               trace("AdUtils: OpenSponsorURL scene: " + sceneName);
               if(sceneName && sceneName.indexOf("game.scenes") != -1)
               {
                  if(sceneName.indexOf("lab1.Lab1") != -1 && shellApi.profileManager.active.isGuest)
                  {
                     trace("AdUtils: going to RedirectToRegistration scene");
                     (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("gameplay","Lands","RedirectToRegistration","-200,-200");
                  }
                  else
                  {
                     sceneClass = ClassUtils.getClassByName(sceneName);
                     x = NaN;
                     y = NaN;
                     if(coords)
                     {
                        coordArr = coords.split(",");
                        x = Number(coordArr[0]);
                        y = Number(coordArr[1]);
                     }
                     trace("AdUtils: loadScene: " + sceneName + " at " + x + "," + y);
                     shellApi.loadScene(sceneClass,x,y);
                  }
               }
               else if(PlatformUtils.inBrowser)
               {
                  AdProxyUtils.saveOriginatingScene(shellApi);
                  if(coords)
                  {
                     (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section(sectName,islandName,sceneName,coords);
                  }
                  else if(sceneName)
                  {
                     (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section(sectName,islandName,sceneName);
                  }
                  else
                  {
                     (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section(sectName,islandName);
                  }
               }
            }
            else
            {
               trace("AdUtils :: Error parsing clickURL " + clickURL);
            }
         }
         else
         {
            if(clickURL == "https://itunes.apple.com/us/app/poptropica/id818709874?mt=8")
            {
               if(PlatformUtils.isAndroid)
               {
                  clickURL = "https://play.google.com/store/apps/details?id=air.com.pearsoned.poptropica";
               }
            }
            if(AppConfig.mobile)
            {
               sceneUIGroup = SceneUIGroup(shellApi.currentScene.groupManager.getGroupById("ui"));
               if(sceneUIGroup)
               {
                  SceneUtil.addTimedEvent(sceneUIGroup,new TimedEvent(0.25,1,Command.create(goSponsor,clickURL)),"openSponsorURL");
               }
               else
               {
                  goSponsor(clickURL);
               }
            }
            else
            {
               goSponsor(clickURL);
            }
         }
      }
      
      public static function goSponsor(clickURL:String) : void
      {
         navigateToURL(new URLRequest(clickURL),"_blank");
      }
      
      public static function parseURLs(aMultipleURL:String) : Array
      {
         var endLoc:Number = NaN;
         var i:Number = NaN;
         var findString:String = null;
         var endString:String = null;
         var loc:Number = NaN;
         var url:String = null;
         var urlArray:Array = [];
         var total:Number = aMultipleURL.split("&var").length;
         if(total == 1)
         {
            urlArray.push(aMultipleURL);
         }
         else
         {
            i = 1;
            while(i <= total)
            {
               findString = "var" + i + "=";
               endString = "&var" + (i + 1) + "=";
               loc = aMultipleURL.indexOf(findString);
               if(i != total)
               {
                  endLoc = aMultipleURL.indexOf(endString);
               }
               else
               {
                  endLoc = aMultipleURL.length;
               }
               url = aMultipleURL.substring(loc + findString.length,endLoc);
               urlArray.push(url);
               i++;
            }
         }
         i = 0;
         while(i != total)
         {
            url = urlArray[i];
            if(url.indexOf("[RANDOM]") > 0)
            {
               url = url.split("[RANDOM]").join(String(Math.floor(Math.random() * 10000000)));
               urlArray[i] = url;
            }
            i++;
         }
         return urlArray;
      }
      
      public static function clearBrandingTimers() : void
      {
         var i:int = 0;
         var timerData:Object = null;
         var campaignTimers:SharedObject = SharedObject.getLocal("CampaignTimers","/");
         campaignTimers.objectEncoding = 0;
         var flush:Boolean = false;
         var currentTime:Date = new Date();
         var lastMidnight:Date = new Date(currentTime.getFullYear(),currentTime.getMonth(),currentTime.getDate(),0,0,0,0);
         if(campaignTimers.data.timers)
         {
            for(i = campaignTimers.data.timers.length - 1; i != -1; )
            {
               timerData = campaignTimers.data.timers[i];
               if(lastMidnight.getTime() > timerData.startTime)
               {
                  trace("Branding check: reset for new day for " + timerData.campaign_name);
                  campaignTimers.data.timers.splice(i,1);
                  flush = true;
               }
               else if(timerData.active)
               {
                  timerData.active = false;
                  flush = true;
               }
               i--;
            }
         }
         if(flush)
         {
            campaignTimers.flush();
         }
      }
      
      public static function checkBranding(group:Group, campaignName:String) : Boolean
      {
         var i:int = 0;
         var timerData:Object = null;
         var adGroup:AdSceneGroup = null;
         var campaignTimers:SharedObject = SharedObject.getLocal("CampaignTimers","/");
         campaignTimers.objectEncoding = 0;
         var flush:Boolean = false;
         var expired:Boolean = false;
         if(campaignTimers.data.timers)
         {
            for(i = campaignTimers.data.timers.length - 1; i != -1; )
            {
               timerData = campaignTimers.data.timers[i];
               if(timerData.campaign_name == campaignName)
               {
                  if(timerData.remainingTime <= 0)
                  {
                     trace("Branding check: timer has expired so remove branding " + campaignName);
                     adGroup = AdSceneGroup(group.getGroupById("AdSceneGroup"));
                     if(adGroup)
                     {
                        adGroup.removeBranding();
                     }
                     if(timerData.active)
                     {
                        timerData.active = false;
                        flush = true;
                     }
                     expired = true;
                  }
                  else
                  {
                     trace("Branding check: timer is still active for " + campaignName);
                     trace("Branding: remaining time for " + campaignName + ": " + timerData.remainingTime);
                     startBrandingTimer(group);
                     if(!timerData.active)
                     {
                        timerData.active = true;
                        flush = true;
                     }
                  }
               }
               i--;
            }
         }
         if(flush)
         {
            campaignTimers.flush();
         }
         return expired;
      }
      
      public static function interactWithCampaign(group:Group, campaignName:String, isWrapper:Boolean = false) : void
      {
         var brandedClips:Array = null;
         var removeBrandingFunct:Function = null;
         var adSceneGroup:AdSceneGroup = null;
         var currDate:Date = null;
         var currTime:Number = NaN;
         var timerData:Object = null;
         var startTimer:Boolean = false;
         var flush:Boolean = false;
         var campaignTimers:SharedObject = null;
         var i:int = 0;
         var testTimer:Object = null;
         if(isWrapper)
         {
            removeBrandingFunct = AdManagerBrowser(group.shellApi.adManager).wrapperManager.clearWrapper;
         }
         else if(group is AdInteriorScene)
         {
            brandedClips = AdInteriorScene(group).brandedClips;
            removeBrandingFunct = AdInteriorScene(group).removeBranding;
         }
         else
         {
            adSceneGroup = AdSceneGroup(group.getGroupById("AdSceneGroup"));
            brandedClips = adSceneGroup.brandedClips;
            removeBrandingFunct = adSceneGroup.removeBranding;
         }
         if(brandedClips || isWrapper)
         {
            currDate = new Date();
            currTime = currDate.getTime();
            startTimer = true;
            flush = false;
            campaignTimers = SharedObject.getLocal("CampaignTimers","/");
            campaignTimers.objectEncoding = 0;
            if(campaignTimers.data.timers)
            {
               for(i = campaignTimers.data.timers.length - 1; i != -1; )
               {
                  testTimer = campaignTimers.data.timers[i];
                  if(testTimer.campaign_name == campaignName)
                  {
                     trace("BrandingTimer init: found existing branding timer for " + campaignName);
                     timerData = testTimer;
                     break;
                  }
                  i--;
               }
            }
            else
            {
               campaignTimers.data.timers = [];
               flush = true;
            }
            if(timerData == null)
            {
               trace("BrandingTimer init: creating new branding timer for " + campaignName);
               timerData = {};
               timerData.campaign_name = campaignName;
               timerData.startTime = currTime;
               timerData.active = true;
               timerData.remainingTime = AdManager(group.shellApi.adManager).brandingDelay * 60;
               campaignTimers.data.timers.push(timerData);
               flush = true;
            }
            else
            {
               trace("BrandingTimer init: time left on existing timer " + timerData.remainingTime);
               if(timerData.remainingTime <= 0)
               {
                  trace("BrandingTimer init: expired branding timer for " + campaignName);
                  removeBrandingFunct();
                  startTimer = false;
                  if(timerData.active)
                  {
                     timerData.active = false;
                     flush = true;
                  }
               }
               else
               {
                  trace("BrandingTimer init: ignoring branding timer for " + campaignName);
                  if(!timerData.active)
                  {
                     timerData.active = true;
                     flush = true;
                  }
               }
            }
            if(flush)
            {
               campaignTimers.flush();
            }
            if(startTimer)
            {
               trace("Branding: remaining: " + timerData.remainingTime);
               startBrandingTimer(group);
            }
         }
      }
      
      private static function startBrandingTimer(group:Group) : void
      {
         trace("BrandingTimer: start");
         SceneUtil.addTimedEvent(group,new TimedEvent(5,0,Command.create(updateBrandingTimer,group)),"brandingTimer");
      }
      
      private static function updateBrandingTimer(group:Group) : void
      {
         var i:int = 0;
         var timerData:Object = null;
         var campaignTimers:SharedObject = SharedObject.getLocal("CampaignTimers","/");
         campaignTimers.objectEncoding = 0;
         var flush:Boolean = false;
         if(campaignTimers.data.timers)
         {
            for(i = campaignTimers.data.timers.length - 1; i != -1; )
            {
               timerData = campaignTimers.data.timers[i];
               if(timerData.active)
               {
                  timerData.remainingTime -= 5;
                  trace("Branding: remaining time for " + timerData.campaign_name + ": " + timerData.remainingTime);
                  if(timerData.remainingTime <= 0)
                  {
                     group.shellApi.adManager.track(timerData.campaign_name,"RemovedBranding");
                     if(group is AdInteriorScene)
                     {
                        AdInteriorScene(group).removeBranding();
                     }
                     else if(group.getGroupById("AdSceneGroup"))
                     {
                        AdSceneGroup(group.getGroupById("AdSceneGroup")).removeBranding();
                     }
                     else
                     {
                        AdManagerBrowser(group.shellApi.adManager).wrapperManager.clearWrapper();
                     }
                     timerData.active = false;
                  }
                  flush = true;
               }
               i--;
            }
            if(flush)
            {
               campaignTimers.flush();
            }
         }
      }
      
      public static function sendTrackingPixels(shellApi:ShellApi, trackingPixelURL:String) : void
      {
         var vURLArray:Array = null;
         if(trackingPixelURL != null)
         {
            vURLArray = parseURLs(trackingPixelURL);
            trace("AdUtils :: sendTrackingPixels : " + vURLArray);
            if(AppConfig.mobile)
            {
               for each(var url:String in vURLArray)
               {
                  if(shellApi.networkAvailable())
                  {
                     sendMobilePixel(url);
                  }
                  else
                  {
                     AdProxyUtils.cacheTrackingPixels(url);
                  }
               }
            }
            else if(ExternalInterface.available)
            {
               ExternalInterface.call("sendTrackingPixels",vURLArray);
            }
         }
      }
      
      public static function sendMobilePixel(url:String) : void
      {
         url += Math.floor(Math.random() * 10000000);
         trace("AdUtils: sending mobile tracking pixel: " + url);
         var request:URLRequest = new URLRequest(url);
         var loader:Loader = new Loader();
         loader.contentLoaderInfo.addEventListener("complete",pixelLoaded);
         loader.contentLoaderInfo.addEventListener("ioError",pixelFailed);
         loader.load(request);
      }
      
      private static function pixelLoaded(e:Event) : void
      {
         e.currentTarget.removeEventListener("complete",pixelLoaded);
         e.currentTarget.removeEventListener("ioError",pixelFailed);
         trace("AdUtils :: mobile tracking pixel loaded successfully.");
      }
      
      private static function pixelFailed(e:Event) : void
      {
         e.currentTarget.removeEventListener("complete",pixelLoaded);
         e.currentTarget.removeEventListener("ioError",pixelFailed);
         trace("AdUtils :: mobile tracking pixel failed to load.");
      }
      
      public static function removeAdParts(profile:ProfileData) : Boolean
      {
         var partID:String = null;
         var i:int = 0;
         var ability:XML = null;
         var profileChanged:Boolean = true;
         var lookConverter:LookConverter = new LookConverter();
         var look:LookData = lookConverter.lookDataFromPlayerLook(profile.look);
         var partsList:Array = ["marks","mouth","facial","hair","pants","shirt","overpants","overshirt","item","item2","pack"];
         for each(var part:String in partsList)
         {
            partID = look.getValue(part);
            if(partID && partID.indexOf("limited") != -1)
            {
               if(look.removeLookAspect(part,partID,true))
               {
                  profileChanged = true;
                  trace("AdUtils: removed ad part: " + part + " id: " + partID);
               }
            }
         }
         lookConverter.playerLookFromLookData(look,profile.look);
         var specialAbilityDatas:Array = profile.specialAbilities;
         for(i = specialAbilityDatas.length - 1; i != -1; )
         {
            ability = specialAbilityDatas[i];
            if(ability.parameters)
            {
               for each(var param:String in ability.parameters.children())
               {
                  if(param.indexOf("limited") != -1)
                  {
                     profileChanged = true;
                     trace("AdUtils: removed ad ability: id: " + ability.@id);
                     specialAbilityDatas.splice(i,1);
                     break;
                  }
               }
            }
            i--;
         }
         return profileChanged;
      }
   }
}

