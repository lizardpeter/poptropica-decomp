package game.components.animation.procedural
{
   import ash.core.Component;
   import game.data.animation.procedural.PerspectiveAnimationLayerData;
   
   public class PerspectiveAnimation extends Component
   {
      
      public var layers:Vector.<PerspectiveAnimationLayerData>;
      
      public var frame:Number = 0;
      
      public var step:Number = 0;
      
      public var baseStep:Number = 0;
      
      public var velocityMultiplier:Number = 0.016666666666666666;
      
      public function PerspectiveAnimation()
      {
         super();
         this.layers = new Vector.<PerspectiveAnimationLayerData>();
      }
   }
}

