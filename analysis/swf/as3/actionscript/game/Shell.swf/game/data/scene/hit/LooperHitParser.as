package game.data.scene.hit
{
   import game.util.DataUtils;
   
   public class LooperHitParser
   {
      
      public function LooperHitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : LooperHitData
      {
         var _loc2_:LooperHitData = new LooperHitData();
         _loc2_.motionRate = DataUtils.useNumber(param1.motionRate,1);
         _loc2_.visualHeight = DataUtils.useNumber(param1.visualHeight,NaN);
         _loc2_.visualWidth = DataUtils.useNumber(param1.visualWidth,NaN);
         _loc2_.event = DataUtils.useString(param1.event,null);
         if(_loc2_.event)
         {
            _loc2_.active = false;
         }
         return _loc2_;
      }
   }
}

