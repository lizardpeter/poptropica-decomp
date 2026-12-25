package game.components.entity.collider
{
   import ash.core.Component;
   
   public class WallCollider extends Component
   {
      
      public var isHit:Boolean;
      
      public var isPushing:Boolean;
      
      public var direction:int;
      
      public function WallCollider()
      {
         super();
      }
   }
}

