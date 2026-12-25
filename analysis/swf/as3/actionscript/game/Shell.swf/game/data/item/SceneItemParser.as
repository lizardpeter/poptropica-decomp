package game.data.item
{
   import flash.utils.Dictionary;
   import game.data.scene.labels.LabelData;
   import game.data.scene.labels.LabelParser;
   import game.util.DataUtils;
   
   public class SceneItemParser
   {
      
      private const EXAMINE:String = "EXAMINE";
      
      public function SceneItemParser()
      {
         super();
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc2_:SceneItemData = null;
         var _loc4_:XML = null;
         var _loc6_:LabelParser = null;
         var _loc5_:uint = 0;
         var _loc3_:Dictionary = new Dictionary(true);
         var _loc7_:XMLList = param1.children();
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length())
         {
            _loc4_ = _loc7_[_loc5_];
            _loc2_ = new SceneItemData();
            _loc2_.id = DataUtils.getString(_loc4_.id);
            _loc2_.collection = DataUtils.getString(_loc4_.collection);
            _loc2_.asset = DataUtils.getString(_loc4_.asset);
            _loc2_.x = DataUtils.getNumber(_loc4_.x);
            _loc2_.y = DataUtils.getNumber(_loc4_.y);
            _loc2_.event = DataUtils.useString(_loc4_.attribute("event"),"default");
            _loc2_.triggeredByEvent = DataUtils.getString(_loc4_.attribute("triggeredByEvent"));
            _loc3_[_loc2_.id] = _loc2_;
            if(_loc4_.hasOwnProperty("label"))
            {
               if(_loc6_ == null)
               {
                  _loc6_ = new LabelParser();
               }
               _loc2_.label = _loc6_.parse(XML(_loc4_.label));
               if(_loc2_.label.text == "EXAMINE")
               {
                  _loc2_.label.text = "";
               }
            }
            else
            {
               _loc2_.label = new LabelData("click","");
            }
            _loc5_++;
         }
         return _loc3_;
      }
   }
}

