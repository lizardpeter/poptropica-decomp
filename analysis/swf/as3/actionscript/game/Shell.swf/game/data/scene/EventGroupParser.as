package game.data.scene
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class EventGroupParser
   {
      
      public static var AND:String = "and";
      
      public static var OR:String = "or";
      
      public static var EVENT:String = "event";
      
      public function EventGroupParser()
      {
         super();
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc6_:EventGroupData = null;
         var _loc3_:XML = null;
         var _loc5_:uint = 0;
         var _loc2_:Dictionary = new Dictionary(true);
         var _loc4_:XMLList = param1.children();
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length())
         {
            _loc3_ = _loc4_[_loc5_];
            _loc6_ = new EventGroupData();
            _loc6_.event = DataUtils.getString(_loc3_.attribute("event"));
            _loc6_.triggerAndSave = DataUtils.getBoolean(_loc3_.attribute("triggerAndSave"));
            _loc6_.onlyTrigger = DataUtils.getBoolean(_loc3_.attribute("onlyTrigger"));
            _loc6_.conditions = parseGroupElements(_loc3_.children())[0];
            _loc2_[_loc6_.event] = _loc6_;
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function parseGroupElements(param1:XMLList) : Vector.<ConditionData>
      {
         var _loc2_:ConditionData = null;
         var _loc5_:XML = null;
         var _loc3_:uint = 0;
         var _loc4_:Vector.<ConditionData> = new Vector.<ConditionData>();
         _loc3_ = 0;
         while(_loc3_ < param1.length())
         {
            _loc5_ = param1[_loc3_];
            _loc2_ = new ConditionData();
            _loc2_.type = DataUtils.getString(_loc5_.name());
            if(_loc2_.type == EVENT)
            {
               _loc2_.event = DataUtils.getString(_loc5_.attribute("type"));
               _loc2_.not = DataUtils.getBoolean(_loc5_.attribute("not"));
            }
            else
            {
               _loc2_.conditions = parseGroupElements(param1[_loc3_].children());
            }
            _loc4_.push(_loc2_);
            _loc3_++;
         }
         return _loc4_;
      }
   }
}

