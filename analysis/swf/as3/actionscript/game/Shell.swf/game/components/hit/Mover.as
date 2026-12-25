package game.components.hit
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class Mover extends Component
   {
      
      public var velocity:Point;
      
      public var acceleration:Point;
      
      public var rotationVelocity:Number;
      
      public var friction:Point;
      
      public var stickToPlatforms:Boolean;
      
      public var overrideVelocity:Boolean;
      
      public function Mover()
      {
         super();
      }
   }
}

