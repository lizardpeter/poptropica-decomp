package game.data.tracking
{
   import game.util.DataUtils;
   
   public class TrackingData
   {
      
      public var event:String;
      
      public var choice:String;
      
      public var subChoice:String;
      
      public var campaign:String;
      
      public var numValLabel:String;
      
      public var numVal:Number;
      
      public var count:String;
      
      public function TrackingData(param1:XML = null)
      {
         super();
         if(param1 != null)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         if(param1.hasOwnProperty("event"))
         {
            this.event = DataUtils.getString(param1.event);
         }
         if(param1.hasOwnProperty("choice"))
         {
            this.choice = DataUtils.getString(param1.choice);
         }
         if(param1.hasOwnProperty("subChoice"))
         {
            this.subChoice = DataUtils.getString(param1.subChoice);
         }
         if(param1.hasOwnProperty("campaign"))
         {
            this.campaign = DataUtils.getString(param1.campaign);
         }
         if(param1.hasOwnProperty("numValLabel"))
         {
            this.numValLabel = DataUtils.getString(param1.numValLabel);
         }
         if(param1.hasOwnProperty("numVal"))
         {
            this.numVal = DataUtils.getNumber(param1.numVal);
         }
         if(param1.hasOwnProperty("count"))
         {
            this.count = DataUtils.getString(param1.count);
         }
      }
   }
}

