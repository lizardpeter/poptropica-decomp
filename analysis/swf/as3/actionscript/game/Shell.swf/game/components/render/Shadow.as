package game.components.render
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.motion.FollowTarget;
   
   public class Shadow extends Component
   {
      
      public var quality:Number;
      
      public var offSetX:Number;
      
      public var offSetY:Number;
      
      public var minAlpha:Number;
      
      public var maxAlpha:Number;
      
      public var scaleGrowth:Number;
      
      public var median:Number;
      
      public var shadow:Entity;
      
      public var source:FollowTarget;
      
      public var display:Display;
      
      public var spatial:Spatial;
      
      public function Shadow()
      {
         super();
         offSetX = offSetY = 0;
         minAlpha = median = scaleGrowth = 0.25;
         maxAlpha = 0.75;
         quality = 1;
      }
   }
}

