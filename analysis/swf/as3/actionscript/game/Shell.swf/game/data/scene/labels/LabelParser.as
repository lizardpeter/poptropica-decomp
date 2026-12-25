package game.data.scene.labels
{
   import game.util.DataUtils;
   
   public class LabelParser
   {
      
      public function LabelParser()
      {
         super();
      }
      
      public function parse(param1:XML) : LabelData
      {
         var _loc2_:LabelData = null;
         _loc2_ = new LabelData();
         _loc2_.id = DataUtils.getString(param1.id);
         _loc2_.x = DataUtils.getNumber(param1.x);
         _loc2_.y = DataUtils.getNumber(param1.y);
         _loc2_.text = DataUtils.useString(String(param1.text).toUpperCase(),"");
         _loc2_.type = DataUtils.useString(param1.type,"click");
         if(param1.hasOwnProperty("offset"))
         {
            _loc2_.offset = DataUtils.getPoint(param1.offset[0]);
         }
         return _loc2_;
      }
   }
}

