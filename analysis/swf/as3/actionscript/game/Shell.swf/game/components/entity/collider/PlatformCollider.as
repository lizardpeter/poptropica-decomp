package game.components.entity.collider
{
   import ash.core.Component;
   
   public class PlatformCollider extends Component
   {
      
      public var isHit:Boolean = false;
      
      public var ignoreNextHit:Boolean;
      
      public var baseGround:Boolean;
      
      public var adjustMotion:Boolean = true;
      
      public var collisionAngleDegrees:Number = 0;
      
      public function PlatformCollider()
      {
         super();
      }
   }
}

