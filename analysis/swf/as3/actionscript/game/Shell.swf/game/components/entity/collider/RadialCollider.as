package game.components.entity.collider
{
   import ash.core.Component;
   
   public class RadialCollider extends Component
   {
      
      public var angle:Number = 0;
      
      public var isHit:Boolean = false;
      
      public var rebound:Number = 0;
      
      public function RadialCollider()
      {
         super();
      }
   }
}

