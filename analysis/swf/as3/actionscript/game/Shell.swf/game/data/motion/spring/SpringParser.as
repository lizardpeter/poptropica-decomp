package game.data.motion.spring
{
   import game.util.DataUtils;
   
   public class SpringParser
   {
      
      public function SpringParser()
      {
         super();
      }
      
      public function parseSet(param1:XML) : SpringSet
      {
         var _loc5_:XML = null;
         var _loc2_:SpringData = null;
         var _loc6_:uint = 0;
         var _loc3_:XMLList = param1.children();
         var _loc4_:SpringSet = new SpringSet();
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length())
         {
            _loc5_ = XML(_loc3_[_loc6_]);
            _loc2_ = new SpringData();
            _loc2_.joint = DataUtils.getString(_loc5_.part);
            _loc2_.leader = DataUtils.getString(_loc5_.leader);
            _loc2_.spring = DataUtils.getNumber(_loc5_.spring);
            _loc2_.damp = DataUtils.getNumber(_loc5_.damp);
            _loc2_.rotateByLeader = DataUtils.getBoolean(_loc5_.rotateByLeader);
            _loc2_.rotateByVelocity = DataUtils.getBoolean(_loc5_.rotateByVelocity);
            _loc2_.rotateRatio = DataUtils.getNumber(_loc5_.rotateRatio);
            _loc2_.offsetX = DataUtils.getNumber(_loc5_.offsetX);
            _loc2_.offsetY = DataUtils.getNumber(_loc5_.offsetY);
            _loc4_.springs.push(_loc2_);
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

