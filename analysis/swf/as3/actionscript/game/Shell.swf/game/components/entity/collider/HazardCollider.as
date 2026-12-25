package game.components.entity.collider
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class HazardCollider extends Component
   {
      
      public var isHit:Boolean;
      
      public var coolDown:Number = 0;
      
      public var interval:Number = 0;
      
      public var velocity:Point;
      
      public var rotation:Number;
      
      public function HazardCollider()
      {
         super();
         velocity = new Point();
      }
   }
}

