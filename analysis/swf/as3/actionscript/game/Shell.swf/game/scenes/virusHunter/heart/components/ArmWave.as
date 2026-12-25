package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   
   public class ArmWave extends Component
   {
      
      public var frequency:Number;
      
      public var amplitude:Number;
      
      public var springConst:Number = 2;
      
      public var baseTheta:Number;
      
      public function ArmWave(frequency:Number = 0.8, amplitude:Number = 0.12566370614359174, baseTheta:Number = 0)
      {
         super();
         this.frequency = frequency;
         this.amplitude = amplitude;
         this.baseTheta = baseTheta;
         setPeriod(1 / frequency);
      }
      
      public function setPeriod(period:Number) : void
      {
         if(period == 0)
         {
            frequency = 0;
            return;
         }
         springConst = 2 * 3.141592653589793 / period;
         springConst *= springConst;
         frequency = 1 / period;
      }
   }
}

