package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   
   public class AngleHit extends Component
   {
      
      public var height:Number;
      
      public var thickness:Number;
      
      public var cos:Number;
      
      public var sin:Number;
      
      public var rebound:Number = 0.5;
      
      public var useSpatialAngle:Boolean = true;
      
      public var enabled:Boolean = true;
      
      public function AngleHit()
      {
         super();
      }
   }
}

