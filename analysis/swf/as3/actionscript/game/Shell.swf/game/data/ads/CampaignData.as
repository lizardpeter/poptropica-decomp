package game.data.ads
{
   import game.data.ParamList;
   import game.util.DataUtils;
   
   public class CampaignData
   {
      
      public var campaignId:String;
      
      public var name:String;
      
      public var video:String;
      
      public var cards:Vector.<String>;
      
      public var boycards:Vector.<String>;
      
      public var girlcards:Vector.<String>;
      
      public var clickUrls:ParamList;
      
      public var impressionUrls:ParamList;
      
      public var clickURL:String;
      
      public var gameID:String = "";
      
      public var gameClass:String;
      
      public function CampaignData(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML = null) : void
      {
         var _loc4_:XMLList = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1 != null)
         {
            if(param1.hasOwnProperty("campaignId"))
            {
               this.campaignId = DataUtils.getString(param1.campaignId);
            }
            else
            {
               trace("Error :: CampaignData :: campaignId must be specified." + param1);
            }
            if(param1.hasOwnProperty("name"))
            {
               this.name = DataUtils.getString(param1.name);
            }
            else
            {
               trace("Error :: CampaignData :: campaignName must be specified.");
            }
            if(param1.hasOwnProperty("video"))
            {
               this.video = DataUtils.getString(param1.video);
            }
            if(param1.hasOwnProperty("clickUrls"))
            {
               clickUrls = new ParamList(XML(param1.clickUrls),"clickUrl");
            }
            if(param1.hasOwnProperty("impressionUrls"))
            {
               impressionUrls = new ParamList(XML(param1.impressionUrls),"impressionUrl");
            }
            if(param1.hasOwnProperty("cards"))
            {
               cards = new Vector.<String>();
               _loc4_ = XML(param1.cards).children();
               _loc2_ = _loc4_.length();
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  cards.push(DataUtils.getString(_loc4_[_loc3_]));
                  _loc3_++;
               }
            }
            if(param1.hasOwnProperty("boycards"))
            {
               boycards = new Vector.<String>();
               _loc4_ = XML(param1.boycards).children();
               _loc2_ = _loc4_.length();
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  boycards.push(DataUtils.getString(_loc4_[_loc3_]));
                  _loc3_++;
               }
            }
            if(param1.hasOwnProperty("girlcards"))
            {
               girlcards = new Vector.<String>();
               _loc4_ = XML(param1.girlcards).children();
               _loc2_ = _loc4_.length();
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  girlcards.push(DataUtils.getString(_loc4_[_loc3_]));
                  _loc3_++;
               }
            }
            trace("CampaignData: xml given, defined campaign " + this.campaignId + " from xml");
         }
         else
         {
            trace("CampaignData: xml was null, failed to define campaign " + this.campaignId + " from xml");
         }
      }
   }
}

