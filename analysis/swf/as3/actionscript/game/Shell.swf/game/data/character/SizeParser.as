package game.data.character
{
   import game.util.DataUtils;
   
   public class SizeParser
   {
      
      public function SizeParser()
      {
         super();
      }
      
      public function parse(param1:XML) : SizeData
      {
         var _loc2_:XMLList = null;
         var _loc3_:XML = null;
         var _loc6_:EdgeData = null;
         var _loc4_:uint = 0;
         var _loc5_:SizeData = new SizeData();
         if(param1.hasOwnProperty("scale"))
         {
            _loc5_.scale = DataUtils.getNumber(param1.scale);
         }
         if(param1.hasOwnProperty("dialogPosition"))
         {
            _loc5_.dialogPositionPercent.x = DataUtils.getNumber(param1.dialogPosition.attribute("xPercent"));
            _loc5_.dialogPositionPercent.y = DataUtils.getNumber(param1.dialogPosition.attribute("yPercent"));
         }
         if(param1.hasOwnProperty("edges"))
         {
            _loc2_ = param1.edges.children();
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length())
            {
               _loc3_ = _loc2_[_loc4_];
               _loc6_ = new EdgeData();
               _loc6_.top = DataUtils.getNumber(_loc3_.attribute("top"));
               _loc6_.bottom = DataUtils.getNumber(_loc3_.attribute("bottom"));
               _loc6_.right = DataUtils.getNumber(_loc3_.attribute("right"));
               _loc6_.left = DataUtils.getNumber(_loc3_.attribute("left"));
               _loc6_.id = DataUtils.getString(_loc3_.attribute("id"));
               _loc5_.addEdgeData(_loc6_);
               _loc4_++;
            }
         }
         return _loc5_;
      }
   }
}

