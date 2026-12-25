package game.data.comm
{
   import game.util.Utils;
   
   public final class BrainTrackingData
   {
      
      public var eventName:String;
      
      public var brain:String;
      
      public var game:String;
      
      public var scene:String;
      
      public var site:String;
      
      public var cluster:String;
      
      public var campaign:String;
      
      public var choice:String;
      
      public var subchoice:String;
      
      public var numvals:String;
      
      public var country:String;
      
      public var gender:String;
      
      public var grade:String;
      
      public var lang:String;
      
      public var platform:String;
      
      public var member:String;
      
      public var login:String;
      
      public var time:String;
      
      public var randomNumber:String;
      
      public function BrainTrackingData()
      {
         super();
      }
      
      public static function instanceFromInitializer(param1:Object) : BrainTrackingData
      {
         return Utils.overlayObjectProperties(param1,new BrainTrackingData()) as BrainTrackingData;
      }
      
      public function get event() : String
      {
         return eventName;
      }
      
      public function set event(param1:String) : void
      {
         eventName = param1;
      }
      
      public function toString() : String
      {
         return "[BrainTrackingData event:" + event + "]";
      }
   }
}

