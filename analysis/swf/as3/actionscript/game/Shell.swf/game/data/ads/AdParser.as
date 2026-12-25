package game.data.ads
{
   import com.poptropica.AppConfig;
   
   public class AdParser
   {
      
      private var _perUserCapGroups:Object = {};
      
      public function AdParser()
      {
         super();
      }
      
      public static function parseAdObject(ad_object:Object) : AdData
      {
         var capGroupID:int = 0;
         var data:AdData = new AdData();
         data.campaign_type = ad_object.campaign_type;
         data.campaign_name = ad_object.campaign_name;
         data.island = ad_object.island;
         var index:int = data.campaign_name.indexOf("|");
         if(index != -1)
         {
            data.suffix = data.campaign_name.substr(index + 1);
            data.campaign_name = data.campaign_name.substr(0,index);
         }
         else if(AppConfig.mobile)
         {
            data.suffix = "Mobile";
         }
         else
         {
            data.suffix = "Web";
         }
         data.offMain = ad_object.offMain;
         trace("AdParser :: parseAdObject : campaign:" + data.campaign_name + ", type:" + data.campaign_type + ", offMain: " + data.offMain + ", island:" + data.island);
         data.campaign_file1 = ad_object.campaign_file1;
         data.campaign_file2 = ad_object.campaign_file2;
         data.clickURL = ad_object.click_through_URL;
         data.impressionURL = ad_object.impression_URL;
         if(data.clickURL == "")
         {
            data.clickURL = null;
         }
         if(data.impressionURL == "")
         {
            data.impressionURL = null;
         }
         data.campaign_cap_count = getCampaignNumber(ad_object.campaign_cap_count);
         data.campaign_cap_period = getCampaignNumber(ad_object.campaign_cap_period);
         data.campaign_cap_num_visits = getCampaignNumber(ad_object.campaign_cap_num_visits);
         data.campaign_cap_first_visit = getCampaignNumber(ad_object.campaign_cap_first_visit);
         if(ad_object.campaign_groups)
         {
            capGroupID = int(ad_object.campaign_groups["Per-User Cap Group"]);
            if(capGroupID)
            {
               trace("AdParser :: parseAdObject : campaign:" + data.campaign_name + " has frequency cap group of id " + capGroupID);
               data.campaign_cap_group = capGroupID;
            }
         }
         splitIntoProperties("clickURL",data);
         splitIntoProperties("impressionURL",data);
         switch(ad_object.campaign_type)
         {
            case "Wrapper":
               data.leftWrapper = parseWrapperPath(ad_object.campaign_file1);
               data.rightWrapper = parseWrapperPath(ad_object.campaign_file2);
               break;
            case "Main Street":
            case "Mobile Main Street":
            case "Billboard":
            case "Mobile Billboard":
               data.videoFile = ad_object.campaign_file2;
               splitIntoProperties("videoFile",data);
         }
         return data;
      }
      
      private static function getCampaignNumber(value:Number) : Number
      {
         if(isNaN(value))
         {
            return 0;
         }
         return value;
      }
      
      private static function splitIntoProperties(name:String, data:Object) : void
      {
         var vList:Array = null;
         var vLen:int = 0;
         var i:int = 0;
         var vValue:String = data[name];
         if(vValue != null && vValue.indexOf(",") != -1)
         {
            vList = vValue.split(",");
            vLen = int(vList.length);
            if(vLen > 1)
            {
               for(i = 0; i != vLen; )
               {
                  data[name + (String(i + 1))] = vList[i];
                  i++;
               }
            }
         }
      }
      
      private static function parseWrapperPath(aPath:String) : String
      {
         var vPrefix:String = "as3_";
         var vSplit:Array = aPath.split("/");
         var vFile:String = vSplit[vSplit.length - 1];
         var dotIndex:int = vFile.indexOf(".");
         if(vFile.indexOf(".jpg") != -1)
         {
            return vSplit[0] + "/" + vPrefix + vFile;
         }
         return vSplit[0] + "/wrappers/" + vPrefix + vFile.substr(0,dotIndex) + "/wrapper.html";
      }
      
      public function parseAMFPHP(o:Object, island:String) : Vector.<AdData>
      {
         var capGroup:AdData = null;
         var list:Vector.<AdData> = new Vector.<AdData>();
         var newList:Vector.<AdData> = parseDataAMFPHP(o.off_main,true,island);
         for each(var data:AdData in newList)
         {
            list.push(data);
         }
         newList = parseDataAMFPHP(o.on_main,false,island);
         for each(data in newList)
         {
            list.push(data);
         }
         for each(data in list)
         {
            if(data.campaign_cap_group && data.campaign_cap_group != 0)
            {
               capGroup = _perUserCapGroups[data.campaign_cap_group];
               if(capGroup)
               {
                  trace("AdParser: applying frequency cap values to campaign " + data.campaign_name + ", count=" + capGroup.campaign_cap_count + ", period=" + capGroup.campaign_cap_period);
                  data.campaign_cap_count = capGroup.campaign_cap_count;
                  data.campaign_cap_period = capGroup.campaign_cap_period;
               }
            }
         }
         return list;
      }
      
      private function parseDataAMFPHP(o:Object, offMain:Boolean, island:String) : Vector.<AdData>
      {
         var ad:Object = null;
         var capAdData:AdData = null;
         var list:Vector.<AdData> = new Vector.<AdData>();
         for(var campaignType:String in o)
         {
            ad = o[campaignType];
            switch(campaignType)
            {
               case "Per-User Cap Group":
                  for(var id:int in ad)
                  {
                     capAdData = parseAdObject(ad[id]);
                     trace("AdParser: per-user cap group with id=" + id + ", count=" + capAdData.campaign_cap_count + ", period=" + capAdData.campaign_cap_period);
                     _perUserCapGroups[id] = capAdData;
                  }
                  continue;
               case "Main Street":
               case "Mobile Main Street":
               case "NPC Friend":
               case "Mobile NPC Friend":
               case "Vendor Cart":
               case "Mobile Vendor Cart":
               case "Mobile Ad Island 1":
               case "Mobile Ad Island 2":
               case "Mobile Ad Island 3":
               case "Web Photo Booth":
               case "Mobile Photo Booth":
               case "AutoCard":
               case "Mobile AutoCard":
                  if(!offMain)
                  {
                     break;
                  }
                  continue;
               default:
                  if(!(campaignType.indexOf("Carousel") != -1 && offMain))
                  {
                     break;
                  }
                  continue;
            }
            ad.island = island;
            ad.offMain = offMain;
            list.push(parseAdObject(ad));
         }
         return list;
      }
   }
}

