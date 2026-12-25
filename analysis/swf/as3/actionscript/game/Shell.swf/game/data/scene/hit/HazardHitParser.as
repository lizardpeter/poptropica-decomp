package game.data.scene.hit
{
   import game.util.DataUtils;
   
   public class HazardHitParser
   {
      
      public function HazardHitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : HazardHitData
      {
         var _loc2_:HazardHitData = new HazardHitData();
         _loc2_.knockBackVelocity = DataUtils.getPoint(param1.knockBackVelocity[0] as XML);
         _loc2_.knockBackCoolDown = DataUtils.useNumber(param1.knockBackCooldown,0.5);
         _loc2_.knockBackInterval = DataUtils.useNumber(param1.knockBackInterval,0);
         _loc2_.velocityByHitAngle = DataUtils.useBoolean(param1.velocityByHitAngle,false);
         return _loc2_;
      }
   }
}

