package game.data.scene.hit
{
   import flash.geom.Point;
   import game.util.DataUtils;
   
   public class MovingHitParser
   {
      
      public function MovingHitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : MovingHitData
      {
         var _loc4_:XMLList = null;
         var _loc5_:XML = null;
         var _loc3_:uint = 0;
         var _loc2_:MovingHitData = new MovingHitData();
         _loc2_.velocity = DataUtils.getNumber(param1.velocity);
         _loc2_.pointIndex = 0;
         _loc2_.points = [];
         _loc2_.visible = DataUtils.getString(param1.visible);
         _loc2_.loop = DataUtils.useBoolean(param1.loop,true);
         _loc2_.pause = DataUtils.useBoolean(param1.pause,false);
         _loc4_ = param1.points.children() as XMLList;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length())
         {
            _loc5_ = _loc4_[_loc3_];
            _loc2_.points.push(new Point(DataUtils.getNumber(_loc5_.x),DataUtils.getNumber(_loc5_.y)));
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

