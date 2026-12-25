package game.data.scene.hit
{
   import game.util.DataUtils;
   
   public class WaterHitParser
   {
      
      public function WaterHitParser()
      {
         super();
      }
      
      public function parse(param1:XML) : WaterHitData
      {
         var _loc2_:WaterHitData = new WaterHitData();
         _loc2_.splashColor1 = DataUtils.getNumber(param1.splashColor1);
         _loc2_.splashColor2 = DataUtils.getNumber(param1.splashColor2);
         if(param1.hasOwnProperty("density"))
         {
            _loc2_.density = DataUtils.getNumber(param1.density);
         }
         if(param1.hasOwnProperty("viscosity"))
         {
            _loc2_.viscosity = DataUtils.getNumber(param1.viscosity);
         }
         if(param1.hasOwnProperty("sceneWide"))
         {
            _loc2_.sceneWide = DataUtils.getBoolean(param1.sceneWide);
         }
         return _loc2_;
      }
   }
}

