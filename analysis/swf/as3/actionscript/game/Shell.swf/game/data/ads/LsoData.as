package game.data.ads
{
   public class LsoData
   {
      
      public var island:String;
      
      public var type:String;
      
      public var offMain:Number = 1;
      
      public var campaign:LsoCampaignData;
      
      public function LsoData(adData:AdData = null)
      {
         super();
         if(adData)
         {
            island = adData.island;
            type = adData.campaign_type;
            offMain = adData.offMain ? 1 : 0;
         }
         campaign = new LsoCampaignData(adData);
      }
   }
}

