package game.data.character
{
   import game.util.DataUtils;
   
   public class DrawLimbParser
   {
      
      public function DrawLimbParser()
      {
         super();
      }
      
      public function parseSet(param1:XML) : DrawLimbSet
      {
         var _loc5_:XML = null;
         var _loc6_:DrawLimbData = null;
         var _loc2_:uint = 0;
         var _loc3_:XMLList = param1.children();
         var _loc4_:DrawLimbSet = new DrawLimbSet();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length())
         {
            _loc5_ = XML(_loc3_[_loc2_]);
            _loc6_ = new DrawLimbData();
            _loc6_.joint = DataUtils.getString(_loc5_.part);
            _loc6_.leader = DataUtils.getString(_loc5_.leader);
            _loc6_.lineWidth = DataUtils.getNumber(_loc5_.lineWidth);
            _loc6_.maxDist = DataUtils.getNumber(_loc5_.maxDist);
            _loc6_.offset = DataUtils.getNumber(_loc5_.offset);
            _loc6_.isBendForward = DataUtils.getBoolean(_loc5_.isBendForward);
            _loc4_.limbs.push(_loc6_);
            _loc2_++;
         }
         return _loc4_;
      }
   }
}

