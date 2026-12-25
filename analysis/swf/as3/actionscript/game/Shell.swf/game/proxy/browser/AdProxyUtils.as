package game.proxy.browser
{
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.components.Spatial;
   import flash.net.SharedObject;
   import game.data.ads.AdData;
   import game.data.ads.AdParser;
   import game.data.ads.LsoData;
   import game.managers.ads.AdManager;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.utils.AdUtils;
   
   public class AdProxyUtils
   {
      
      public function AdProxyUtils()
      {
         super();
      }
      
      private static function getCampaignDataLSO() : SharedObject
      {
         var lso:SharedObject = SharedObject.getLocal("campaignData","/");
         lso.objectEncoding = 0;
         return lso;
      }
      
      public static function getCampaignsFromLSO(adManager:AdManager, adTypes:Array) : void
      {
         var lsoCampaign:Object = null;
         var newIslands:Array = [];
         var lso:SharedObject = getCampaignDataLSO();
         if(!lso.data.hasOwnProperty("campaigns"))
         {
            adManager.shellApi.logWWW("no campaign data found");
            return;
         }
         var campaigns:Object = lso.data.campaigns;
         if(!campaigns)
         {
            adManager.shellApi.logWWW("no campaign data found");
            return;
         }
         for each(var o:Object in campaigns)
         {
            if(o.island != null && (adTypes.indexOf(o.type) != -1 || o.type == "Photo Booth Interior"))
            {
               if(o.campaign.campaign_cap_count == 0)
               {
                  if(newIslands.indexOf(o.island) == -1)
                  {
                     newIslands.push(o.island);
                  }
                  if(DataUtils.validString(o.campaign.campaign_name))
                  {
                     createCampaignFromLSOObject(adManager,o);
                  }
                  else
                  {
                     adManager.shellApi.logWWW("WARNING: skipping an invalid campaign object");
                  }
               }
            }
         }
         for each(o in campaigns)
         {
            if(o.island != null && adTypes.indexOf(o.type) != -1)
            {
               lsoCampaign = o.campaign;
               if(lsoCampaign.campaign_cap_count != 0 && newIslands.indexOf(o.island) != -1)
               {
                  if(lsoCampaign.campaign_cap_num_visits < lsoCampaign.campaign_cap_count)
                  {
                     if(DataUtils.validString(lsoCampaign.campaign_name))
                     {
                        createCampaignFromLSOObject(adManager,o);
                     }
                     else
                     {
                        adManager.shellApi.logWWW("WARNING: skipping an invalid campaign object");
                     }
                  }
               }
            }
         }
      }
      
      private static function createCampaignFromLSOObject(adManager:AdManager, o:Object, makeActive:Boolean = true, isCustomIsland:Boolean = false) : Object
      {
         var campaignObj:Object = {};
         campaignObj.campaign_type = o.type;
         campaignObj.island = o.island;
         campaignObj.offMain = o.offMain;
         if(isCustomIsland)
         {
            campaignObj.offMain = true;
         }
         var lsoCampaign:Object = o.campaign;
         campaignObj.campaign_name = lsoCampaign.campaign_name;
         campaignObj.click_through_URL = lsoCampaign.click_through_URL;
         campaignObj.impression_URL = lsoCampaign.impression_URL;
         campaignObj.campaign_file1 = lsoCampaign.campaign_file1;
         campaignObj.campaign_file2 = lsoCampaign.campaign_file2;
         campaignObj.campaign_cap_count = int(getCampaignLSOProperty(lsoCampaign,"campaign_cap_count"));
         campaignObj.campaign_cap_period = int(getCampaignLSOProperty(lsoCampaign,"campaign_cap_period"));
         campaignObj.campaign_cap_group = int(getCampaignLSOProperty(lsoCampaign,"campaign_cap_group"));
         campaignObj.campaign_cap_num_visits = int(getCampaignLSOProperty(lsoCampaign,"campaign_cap_num_visits"));
         campaignObj.campaign_cap_first_visit = getCampaignLSOProperty(lsoCampaign,"campaign_cap_first_visit");
         if(makeActive)
         {
            adManager.makeAdDataCampaignsActive(AdParser.parseAdObject(campaignObj));
            adManager.shellApi.logWWW("AdProxyUtils :: create campaign from LSO object: " + lsoCampaign.campaign_name + " on island " + o.island + " offMain=" + o.offMain);
         }
         return campaignObj;
      }
      
      private static function getCampaignLSOProperty(o:Object, name:String) : Number
      {
         if(o[name])
         {
            return Number(o[name]);
         }
         return 0;
      }
      
      public static function saveCampaignsToLSO(dataArray:Vector.<AdData>) : void
      {
         var found:Boolean = false;
         var lsoData:LsoData = null;
         var updateLSO:Boolean = false;
         var lso:SharedObject = getCampaignDataLSO();
         if(lso.data.campaigns == null)
         {
            lso.data.campaigns = [];
            updateLSO = true;
         }
         var campaigns:Object = lso.data.campaigns;
         if(lso.data.islands == null)
         {
            lso.data.islands = [];
            updateLSO = true;
         }
         for each(var adData:AdData in dataArray)
         {
            found = false;
            for each(var o:Object in campaigns)
            {
               if(o.campaign.campaign_name == adData.campaign_name && o.island == adData.island)
               {
                  found = true;
                  break;
               }
            }
            if(!found)
            {
               trace("AdProxyUtils :: Adding campaign to LSO: " + adData.campaign_name);
               lsoData = new LsoData(adData);
               campaigns.push(lsoData);
               updateLSO = true;
               if(lso.data.islands == null)
               {
                  lso.data.islands = [];
               }
               if(lso.data.islands[adData.island] == null)
               {
                  lso.data.islands[adData.island] = true;
               }
            }
         }
         if(updateLSO)
         {
            lso.flush();
         }
      }
      
      public static function saveCampaignToLSO(adData:AdData, island:String, adManager:AdManager) : int
      {
         var i:int = 0;
         var o:Object = null;
         var lsoCampaign:Object = null;
         var firstVisit:Number = NaN;
         var now:Date = null;
         var nowUTC:Number = NaN;
         var newAdTypes:Array = null;
         var campaignIsland:String = null;
         var type:String = null;
         var lsoData:LsoData = null;
         var cappedCampaigns:Array = [];
         var reachedCap:Boolean = false;
         var currentVisits:int = -1;
         var lso:SharedObject = getCampaignDataLSO();
         if(lso.data.campaigns == null)
         {
            lso.data.campaigns = [];
         }
         var lsoCampaigns:Object = lso.data.campaigns;
         for(i = lsoCampaigns.length - 1; i != -1; )
         {
            o = lsoCampaigns[i];
            lsoCampaign = o.campaign;
            if(o.type == "capped")
            {
               cappedCampaigns.push(lsoCampaign.campaign_name);
            }
            if(lsoCampaign.campaign_name == adData.campaign_name && o.island == island && o.offMain == adData.offMain)
            {
               lsoCampaigns.splice(i,1);
            }
            i--;
         }
         if(adData.campaign_cap_count != 0)
         {
            trace("AdProxyUtils: saveCampaignToLSO: frequency cap exists for campaign " + adData.campaign_name + " with cap of " + adData.campaign_cap_count);
            currentVisits = adData.campaign_cap_num_visits;
            firstVisit = adData.campaign_cap_first_visit;
            for each(o in lsoCampaigns)
            {
               if(o.island != "Custom" && o.type != "capped")
               {
                  lsoCampaign = o.campaign;
                  if(lsoCampaign.campaign_name == adData.campaign_name || adData.campaign_cap_group != 0 && lsoCampaign.campaign_cap_group == adData.campaign_cap_group)
                  {
                     if(adData.campaign_cap_group != 0)
                     {
                        trace("AdProxyUtils: saveCampaignToLSO: found matching frequency cap group ID " + adData.campaign_cap_group + " for campaign " + lsoCampaign.campaign_name);
                     }
                     if(lsoCampaign.campaign_cap_first_visit != 0)
                     {
                        if(firstVisit == 0 || lsoCampaign.campaign_cap_first_visit > firstVisit)
                        {
                           currentVisits = int(lsoCampaign.campaign_cap_num_visits);
                           firstVisit = Number(lsoCampaign.campaign_cap_first_visit);
                           trace("AdProxyUtils: saveCampaignToLSO: found matching frequency cap campaign " + lsoCampaign.campaign_name + " numVisits: " + currentVisits);
                        }
                        else if(lsoCampaign.campaign_cap_first_visit == firstVisit)
                        {
                           if(lsoCampaign.campaign_cap_num_visits > currentVisits)
                           {
                              currentVisits = int(lsoCampaign.campaign_cap_num_visits);
                              trace("AdProxyUtils: saveCampaignToLSO: found matching frequency cap campaign " + lsoCampaign.campaign_name + " numVisits: " + currentVisits);
                           }
                        }
                     }
                  }
               }
            }
            now = new Date();
            nowUTC = Date.UTC(now.getFullYear(),now.getMonth(),now.getDate(),now.getHours(),now.getMinutes(),now.getSeconds());
            if(firstVisit == 0)
            {
               firstVisit = nowUTC;
               if(adData.campaign_cap_group == 0)
               {
                  currentVisits = 0;
               }
               trace("AdProxyUtils: saveCampaignToLSO: frequency cap first visit doesn\'t exist, recording current time for " + adData.campaign_name + " num visits: " + currentVisits);
            }
            else if(nowUTC - firstVisit > adData.campaign_cap_period * 1000)
            {
               firstVisit = nowUTC;
               if(adData.campaign_cap_group == 0)
               {
                  currentVisits = 0;
               }
               trace("AdProxyUtils: saveCampaignToLSO: frequency cap period exceeded; recording current time for " + adData.campaign_name + " num visits: " + currentVisits);
            }
            if(++currentVisits > adData.campaign_cap_count)
            {
               currentVisits = adData.campaign_cap_count;
            }
            trace("AdProxyUtils: saveCampaignToLSO: frequency cap is now " + currentVisits + " for " + adData.campaign_name);
            adData.campaign_cap_num_visits = currentVisits;
            adData.campaign_cap_first_visit = firstVisit;
            if(adData.campaign_cap_group != 0)
            {
               for(i = lsoCampaigns.length - 1; i != -1; )
               {
                  if(lsoCampaigns[i].island != "Custom")
                  {
                     lsoCampaign = lsoCampaigns[i].campaign;
                     if(lsoCampaign.campaign_cap_group == adData.campaign_cap_group)
                     {
                        lsoCampaign.campaign_cap_num_visits = currentVisits;
                        lsoCampaign.campaign_cap_first_visit = firstVisit;
                        trace("AdProxyUtils: saveCampaignToLSO: frequency cap num visits for campaign " + lsoCampaign.campaign_name + " is now " + currentVisits);
                     }
                  }
                  i--;
               }
            }
            if(currentVisits == adData.campaign_cap_count)
            {
               reachedCap = true;
               trace("AdProxyUtils: saveCampaignToLSO: frequency cap reached for: " + adData.campaign_name);
            }
         }
         if(lso.data.islands == null)
         {
            lso.data.islands = [];
         }
         if(lso.data.islands[island] == null)
         {
            lso.data.islands[island] = true;
         }
         if(reachedCap)
         {
            newAdTypes = [adData.campaign_type];
            for(i = lsoCampaigns.length - 1; i != -1; )
            {
               campaignIsland = lsoCampaigns[i].island;
               if(campaignIsland != "Custom" && lsoCampaigns[i].type != "capped")
               {
                  lsoCampaign = lsoCampaigns[i].campaign;
                  if(adData.campaign_cap_group != 0 && lsoCampaign.campaign_cap_group == adData.campaign_cap_group)
                  {
                     type = lsoCampaigns[i].type;
                     if(newAdTypes.indexOf(type) == -1)
                     {
                        newAdTypes.push(type);
                     }
                  }
                  if(lsoCampaign.campaign_name == adData.campaign_name)
                  {
                     trace("AdProxyUtils: saveCampaignToLSO: deleting frequency cap ad: " + adData.campaign_name + " on island: " + campaignIsland);
                     lsoCampaigns.splice(i,1);
                  }
               }
               i--;
            }
            if(!adManager.offMain && adManager.allowRemainingAds.indexOf(adData.campaign_cap_group) == -1)
            {
               adManager.allowRemainingAds.push(adData.campaign_cap_group);
            }
            createCappedCampaign(adData,adManager,lso,cappedCampaigns);
            if(!AppConfig.mobile)
            {
               trace("AdProxyUtils: saveCampaignToLSO: pulling new campaigns from CMS to replace frequency capped ads: " + adData.campaign_type);
               adManager.getCampaignFromCMS(island,newAdTypes);
            }
         }
         else
         {
            trace("AdProxyUtils: saveCampaignToLSO: adding new campaign to LSO: " + adData.campaign_name);
            lsoData = new LsoData(adData);
            lsoCampaigns.push(lsoData);
         }
         lso.flush();
         return currentVisits - adData.campaign_cap_count;
      }
      
      public static function getCappedCampaigns(adManager:AdManager) : Array
      {
         var now:Date = null;
         var nowUTC:Number = NaN;
         var i:int = 0;
         var lsoCampaign:Object = null;
         var timeRemaining:Number = NaN;
         var o:Object = null;
         var campaignObj:Object = null;
         var lso:SharedObject = getCampaignDataLSO();
         var cappedCampaigns:Array = [];
         var lsoCampaigns:Array = lso.data.campaigns;
         if(lsoCampaigns)
         {
            now = new Date();
            nowUTC = Date.UTC(now.getFullYear(),now.getMonth(),now.getDate(),now.getHours(),now.getMinutes(),now.getSeconds());
            for(i = lsoCampaigns.length - 1; i != -1; )
            {
               if(lsoCampaigns[i].type == "capped")
               {
                  lsoCampaign = lsoCampaigns[i].campaign;
                  if(nowUTC - lsoCampaign.campaign_cap_first_visit > lsoCampaign.campaign_cap_period * 1000)
                  {
                     trace("AdProxyUtils: getCappedCampaigns: deleting frequency capped campaign because timer has ended: " + lsoCampaign.campaign_name);
                     lsoCampaigns.splice(i,1);
                  }
                  else
                  {
                     timeRemaining = -(nowUTC - lsoCampaign.campaign_cap_first_visit - lsoCampaign.campaign_cap_period * 1000) / 1000 / 60 / 60;
                     trace("AdProxyUtils: getCappedCampaigns: keeping frequency cap campaign: " + lsoCampaign.campaign_name + " Hours remaining: " + timeRemaining);
                     cappedCampaigns.push(lsoCampaign.campaign_name);
                  }
               }
               i--;
            }
            if(cappedCampaigns.length != 0)
            {
               trace("AdProxyUtils: getCappedCampaigns: Current frequency capped campaigns: " + cappedCampaigns);
               for each(var campaignName:String in cappedCampaigns)
               {
                  for(i = lsoCampaigns.length - 1; i != -1; )
                  {
                     if(lsoCampaigns[i].type != "capped")
                     {
                        if(lsoCampaigns[i].campaign.campaign_name == campaignName)
                        {
                           trace("AdProxyUtils: getCappedCampaigns: deleted frequency cap original campaign from LSO before calling CMS: " + campaignName);
                           lsoCampaigns.splice(i,1);
                        }
                     }
                     i--;
                  }
               }
            }
            for(i = lsoCampaigns.length - 1; i != -1; )
            {
               o = lsoCampaigns[i];
               if(o.island != "Custom" && o.type != "capped")
               {
                  lsoCampaign = o.campaign;
                  if(lsoCampaign.campaign_cap_count != 0)
                  {
                     if(lsoCampaign.campaign_cap_num_visits >= lsoCampaign.campaign_cap_count)
                     {
                        trace("AdProxyUtils: getCappedCampaigns: ad is expired: " + lsoCampaign.campaign_name + " allowed frequency cap groups: " + adManager.allowRemainingAds + " loaded ads: " + adManager.adsLoaded);
                        if(adManager.allowRemainingAds.indexOf(lsoCampaign.campaign_cap_group) == -1 || adManager.adsLoaded.indexOf(lsoCampaign.campaign_name) != -1)
                        {
                           campaignObj = createCampaignFromLSOObject(adManager,o,false);
                           createCappedCampaign(campaignObj,adManager,lso,cappedCampaigns);
                           lsoCampaigns.splice(i,1);
                           lso.flush();
                           trace("AdProxyUtils: getCappedCampaigns: Created frequency capped ad for " + lsoCampaign.campaign_name);
                        }
                     }
                  }
               }
               i--;
            }
         }
         return cappedCampaigns;
      }
      
      private static function createCappedCampaign(adData:Object, adManager:AdManager, lso:SharedObject, cappedCampaigns:Array) : void
      {
         var capCampaignObj:Object = null;
         var vObj:Object = null;
         var found:Boolean = false;
         for each(var capCampaign:String in cappedCampaigns)
         {
            if(capCampaign == adData.campaign_name)
            {
               found = true;
               break;
            }
         }
         if(!found)
         {
            trace("AdProxyUtils: createCappedCampaign: frequency capped campaign has been added to the AS2 LSO for " + adData.campaign_name + " type: " + adData.campaign_type);
            capCampaignObj = {};
            capCampaignObj.campaign_name = adData.campaign_name;
            capCampaignObj.campaign_cap_count = adData.campaign_cap_count;
            capCampaignObj.campaign_cap_period = adData.campaign_cap_period;
            capCampaignObj.campaign_cap_group = adData.campaign_cap_group;
            capCampaignObj.campaign_cap_num_visits = adData.campaign_cap_num_visits;
            capCampaignObj.campaign_cap_first_visit = adData.campaign_cap_first_visit;
            vObj = {};
            vObj.type = "capped";
            vObj.prev_type = adData.campaign_type;
            vObj.campaign = capCampaignObj;
            lso.data.campaigns.push(vObj);
            cappedCampaigns.push(adData.campaign_name);
         }
         adManager.removeAdDataByName(adData.campaign_name);
      }
      
      public static function checkExpiredCappedCampaigns() : Array
      {
         var now:Date = null;
         var nowUTC:Number = NaN;
         var i:int = 0;
         var lsoCampaign:Object = null;
         var prevType:String = null;
         var expired:Array = [];
         var lso:SharedObject = getCampaignDataLSO();
         var lsoCampaigns:Array = lso.data.campaigns;
         if(lsoCampaigns)
         {
            now = new Date();
            nowUTC = Date.UTC(now.getFullYear(),now.getMonth(),now.getDate(),now.getHours(),now.getMinutes(),now.getSeconds());
            for(i = lsoCampaigns.length - 1; i != -1; )
            {
               if(lsoCampaigns[i].type == "capped")
               {
                  lsoCampaign = lsoCampaigns[i].campaign;
                  if(nowUTC - lsoCampaign.campaign_cap_first_visit > lsoCampaign.campaign_cap_period * 1000)
                  {
                     prevType = lsoCampaigns[i].prev_type;
                     trace("AdProxyUtils: checkExpiredCappedCampaigns: frequency capped campaign has expired: " + lsoCampaign.campaign_name + " type: " + prevType);
                     if(prevType && expired.indexOf(prevType) == -1)
                     {
                        expired.push(prevType);
                     }
                  }
               }
               i--;
            }
         }
         return expired;
      }
      
      public static function saveCampaignToCustomIsland(campaignName:String) : void
      {
         var i:int = 0;
         var lsoCampaign:Object = null;
         var lsoData:LsoData = null;
         var lso:SharedObject = getCampaignDataLSO();
         if(lso.data.campaigns == null)
         {
            lso.data.campaigns = [];
         }
         var campaigns:Array = lso.data.campaigns;
         for(i = campaigns.length - 1; i != -1; )
         {
            if(campaigns[i].island == "Custom")
            {
               campaigns.splice(i,1);
            }
            i--;
         }
         for each(var o:Object in campaigns)
         {
            lsoCampaign = o.campaign;
            if(lsoCampaign.campaign_name == campaignName)
            {
               trace("AdProxyUtils :: Creating custom island for " + lsoCampaign.campaign_name);
               lsoData = new LsoData();
               lsoData.type = "Main Street";
               lsoData.island = "Custom";
               lsoData.offMain = 0;
               for(var j:String in lsoCampaign)
               {
                  lsoData.campaign.campaign_name = lsoCampaign.campaign_name;
                  lsoData.campaign.click_through_URL = lsoCampaign.click_through_URL;
                  lsoData.campaign.impression_URL = lsoCampaign.impression_URL;
                  lsoData.campaign.campaign_file1 = lsoCampaign.campaign_file1;
                  lsoData.campaign.campaign_file2 = lsoCampaign.campaign_file2;
               }
               campaigns.push(lsoData);
               lso.flush();
               return;
            }
         }
         trace("AdProxyUtils :: no campaign match found when saving to Custom island.");
      }
      
      public static function getCampaignFromCustomIsland(adManager:AdManager) : Boolean
      {
         var lso:SharedObject = getCampaignDataLSO();
         if(lso.data.campaigns == null)
         {
            return false;
         }
         var campaigns:Object = lso.data.campaigns;
         for each(var o:Object in campaigns)
         {
            if(o.island == "Custom")
            {
               trace("AdProxyUtils :: pulling custom campaign " + o.campaign.campaign_name);
               createCampaignFromLSOObject(adManager,o,true,true);
               return true;
            }
         }
         return false;
      }
      
      private static function getTransitTokenLSO() : SharedObject
      {
         var lso:SharedObject = SharedObject.getLocal("TransitToken","/");
         lso.objectEncoding = 0;
         return lso;
      }
      
      public static function saveOriginatingScene(shellApi:ShellApi) : void
      {
         var spatial:Spatial = null;
         trace("AdProxyUtils :: saving originating scene");
         var lso:SharedObject = getTransitTokenLSO();
         var className:String = ClassUtils.getNameByObject(shellApi.sceneManager.currentScene);
         var classArray:Array = className.split("::");
         className = classArray[0] + "." + classArray[1];
         if(lso.data.returnQuest == null)
         {
            lso.data.returnQuest = {};
         }
         lso.data.returnQuest.scene = className;
         lso.data.returnQuest.island = shellApi.island;
         if(shellApi.player)
         {
            spatial = shellApi.player.get(Spatial);
            if(spatial)
            {
               lso.data.returnQuest.xPos = spatial.x;
               lso.data.returnQuest.yPos = spatial.y;
               lso.data.returnQuest.dir = spatial.scaleX < 0 ? "left" : "right";
            }
         }
         lso.flush();
      }
      
      public static function checkReturnScene(shellApi:ShellApi, destinationScene:String) : Boolean
      {
         var lso:SharedObject = null;
         if(destinationScene == "return")
         {
            lso = getTransitTokenLSO();
            if(lso.data.returnQuest)
            {
               shellApi.island = lso.data.returnQuest.island;
               shellApi.sceneManager.previousScene = lso.data.returnQuest.scene;
               shellApi.sceneManager.previousSceneX = lso.data.returnQuest.xPos;
               shellApi.sceneManager.previousSceneY = lso.data.returnQuest.yPos;
               shellApi.sceneManager.previousSceneDirection = lso.data.returnQuest.dir;
               lso.data.returnQuest = null;
               delete lso.data.returnQuest;
               lso.flush();
               return true;
            }
         }
         return false;
      }
      
      private static function getTrackingPixelsLSO() : SharedObject
      {
         var lso:SharedObject = SharedObject.getLocal("TrackingPixels","/");
         lso.objectEncoding = 0;
         return lso;
      }
      
      public static function cacheTrackingPixels(url:String) : void
      {
         var lso:SharedObject = getTrackingPixelsLSO();
         if(!lso.data.pixels)
         {
            lso.data.pixels = [];
         }
         lso.data.pixels.push(url);
         lso.flush();
      }
      
      public static function sendCachedTrackingPixels() : void
      {
         var lso:SharedObject = getTrackingPixelsLSO();
         if(lso.data.pixels)
         {
            for each(var url:String in lso.data.pixels)
            {
               AdUtils.sendMobilePixel(url);
            }
            lso.data.pixels = null;
            delete lso.data.pixels;
            lso.flush();
         }
      }
   }
}

