package game.data.ads
{
   public class ActivityTimerData
   {
      
      public var event:ActivityTimerDataEvent;
      
      public var started:Boolean = false;
      
      public var start:int = 0;
      
      public var end:int = 0;
      
      public var campaign:String;
      
      public var choice:String = "TotalTime";
      
      public var persist:Boolean = false;
      
      public var onlyTrackOnComplete:Boolean = false;
      
      public function ActivityTimerData()
      {
         super();
      }
   }
}

