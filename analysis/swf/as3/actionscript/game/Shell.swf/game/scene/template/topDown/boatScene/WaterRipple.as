package game.scene.template.topDown.boatScene
{
   import ash.core.Component;
   
   public class WaterRipple extends Component
   {
      
      public var baseGrowthRate:Number = 0.01;
      
      public var growRateMultiplier:Number = 0.02;
      
      public var baseFadeRate:Number = 0.005;
      
      public var motionBasedFadeRate:Number = 0.01;
      
      public var asset:String;
      
      public var motionFactor:Number = 1;
      
      public function WaterRipple()
      {
         super();
      }
   }
}

