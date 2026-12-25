package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class SimpleWave extends Component
   {
      
      public var curAngle:Number = 0;
      
      public var omega:Number;
      
      public var xAmplitude:Number;
      
      public var yAmplitude:Number;
      
      public var origin:Point;
      
      public function SimpleWave(omega:Number = 0, xAmp:Number = 0, yAmp:Number = 0)
      {
         super();
         this.omega = omega;
         this.xAmplitude = xAmp;
         this.yAmplitude = yAmp;
      }
   }
}

