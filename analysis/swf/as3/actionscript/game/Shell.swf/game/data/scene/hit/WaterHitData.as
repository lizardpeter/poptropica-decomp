package game.data.scene.hit
{
   public class WaterHitData extends HitDataComponent
   {
      
      public var splashColor1:uint;
      
      public var splashColor2:uint;
      
      public var density:Number;
      
      public var viscosity:Number;
      
      public var sceneWide:Boolean = false;
      
      public function WaterHitData()
      {
         super();
      }
   }
}

