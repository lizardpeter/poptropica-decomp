package game.data.scene.hit
{
   import game.util.DataUtils;
   
   public class MoverHitParser
   {
      
      public function MoverHitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : MoverHitData
      {
         var _loc2_:MoverHitData = new MoverHitData();
         if(param1.hasOwnProperty("velocity"))
         {
            _loc2_.velocity = DataUtils.getPoint(param1.velocity[0] as XML);
         }
         if(param1.hasOwnProperty("acceleration"))
         {
            _loc2_.acceleration = DataUtils.getPoint(param1.acceleration[0] as XML);
         }
         if(param1.hasOwnProperty("friction"))
         {
            _loc2_.friction = DataUtils.getPoint(param1.friction[0] as XML);
         }
         if(param1.hasOwnProperty("rotationVelocity"))
         {
            _loc2_.rotationVelocity = DataUtils.getNumber(param1.rotationVelocity[0] as XML);
         }
         if(param1.hasOwnProperty("stickToPlatforms"))
         {
            _loc2_.stickToPlatforms = DataUtils.getBoolean(param1.stickToPlatforms[0] as XML);
         }
         else
         {
            _loc2_.stickToPlatforms = false;
         }
         if(param1.hasOwnProperty("bounce"))
         {
            _loc2_.bounce = DataUtils.getNumber(param1.bounce[0] as XML);
         }
         else
         {
            _loc2_.bounce = 0;
         }
         if(param1.hasOwnProperty("overrideVelocity"))
         {
            _loc2_.overrideVelocity = DataUtils.getBoolean(param1.overrideVelocity[0] as XML);
         }
         else
         {
            _loc2_.overrideVelocity = false;
         }
         return _loc2_;
      }
   }
}

