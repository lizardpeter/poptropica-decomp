package game.data.photos
{
   import flash.utils.Dictionary;
   
   public class PhotoData
   {
      
      public static const TRIGGER_EVENT:String = "event";
      
      public static const TRIGGER_ITEM:String = "item";
      
      public static const TRIGGER_LOCATION:String = "location";
      
      public var id:String;
      
      public var trigger:String;
      
      public var params:Dictionary;
      
      public function PhotoData(param1:XML)
      {
         super();
         params = new Dictionary();
         if(param1)
         {
            parse(param1);
         }
      }
      
      public function parse(param1:XML) : void
      {
         var _loc3_:String = null;
         if(param1.attribute("id"))
         {
            id = param1.@id;
         }
         if(param1.attribute("trigger"))
         {
            trigger = param1.@trigger;
         }
         for each(var _loc2_:XML in param1.param)
         {
            _loc3_ = _loc2_.@id;
            params[_loc3_] = _loc2_.toString();
         }
      }
      
      public function toString() : String
      {
         return "[PhotoData id:" + id + " trigger:" + trigger + " params:" + params + "]";
      }
   }
}

