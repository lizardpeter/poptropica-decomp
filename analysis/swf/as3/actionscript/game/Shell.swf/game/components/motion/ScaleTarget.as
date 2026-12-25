package game.components.motion
{
   import ash.core.Component;
   
   public class ScaleTarget extends Component
   {
      
      public var target:Number;
      
      public var scaleStep:Number = 0.5;
      
      public function ScaleTarget(param1:Number = NaN)
      {
         super();
         this.target = param1;
      }
   }
}

