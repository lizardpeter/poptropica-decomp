package game.scenes.carnival.shared.ferrisWheel.components
{
   import ash.core.Component;
   
   public class FerrisAxle extends Component
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var theta:Number;
      
      public var _angularVelocity:Number = 0;
      
      public function FerrisAxle(x:Number, y:Number, theta:Number = 0)
      {
         super();
         this.x = x;
         this.y = y;
         this.theta = theta;
      }
   }
}

