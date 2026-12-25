package game.data.scene
{
   import flash.utils.Dictionary;
   import game.data.scene.labels.LabelParser;
   import game.util.DataUtils;
   
   public class DoorParser
   {
      
      public function DoorParser()
      {
         super();
      }
      
      public function parse(param1:*, param2:Boolean = false) : Dictionary
      {
         var _loc3_:XMLList = null;
         var _loc4_:DoorData = null;
         var _loc5_:XML = null;
         var _loc8_:LabelParser = null;
         var _loc7_:uint = 0;
         var _loc6_:Dictionary = new Dictionary(true);
         if(param1 is XMLList)
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = param1.children();
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length())
         {
            _loc5_ = _loc3_[_loc7_];
            _loc4_ = parseDoor(_loc5_);
            if(_loc6_[_loc4_.id] == null && !param2)
            {
               _loc6_[_loc4_.id] = new Dictionary(true);
            }
            if(param2)
            {
               _loc6_[_loc4_.id] = _loc4_;
            }
            else
            {
               _loc6_[_loc4_.id][_loc4_.event] = _loc4_;
            }
            if(_loc5_.hasOwnProperty("label"))
            {
               if(_loc8_ == null)
               {
                  _loc8_ = new LabelParser();
               }
               _loc4_.label = _loc8_.parse(XML(_loc5_.label));
               _loc4_.label.text = _loc4_.label.text.toUpperCase();
            }
            if(_loc5_.hasOwnProperty("connectingSceneDoors"))
            {
               _loc4_.connectingSceneDoors = parse(_loc5_.connectingSceneDoors.door,true);
            }
            _loc7_++;
         }
         return _loc6_;
      }
      
      public function parseDoor(param1:*) : DoorData
      {
         var _loc2_:DoorData = new DoorData();
         _loc2_.id = DataUtils.getString(param1.attribute("id"));
         _loc2_.destinationScene = DataUtils.getString(param1.scene);
         _loc2_.destinationSceneX = DataUtils.getNumber(param1.x);
         _loc2_.destinationSceneY = DataUtils.getNumber(param1.y);
         var _loc3_:String = _loc2_.destinationScene;
         _loc2_.adDoor = _loc3_.indexOf("Global") != -1 || _loc3_.indexOf("|") != -1 || (_loc3_ = "previousScene");
         if(param1.hasOwnProperty("minDistance"))
         {
            _loc2_.minDistanceX = DataUtils.getNumber(param1.minDistance.x);
            _loc2_.minDistanceY = DataUtils.getNumber(param1.minDistance.y);
         }
         _loc2_.destinationSceneDirection = DataUtils.getString(param1.direction);
         _loc2_.type = "door";
         _loc2_.openOnHit = DataUtils.getBoolean(param1.openOnHit);
         _loc2_.event = DataUtils.useString(param1.attribute("event"),"default");
         _loc2_.triggeredByEvent = DataUtils.getString(param1.attribute("triggeredByEvent"));
         return _loc2_;
      }
   }
}

