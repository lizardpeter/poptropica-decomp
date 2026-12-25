package game.components.hit
{
   import ash.core.Component;
   
   public class ProjectileCollider extends Component
   {
      
      public var isHit:Boolean = false;
      
      public var hits:Vector.<String> = new Vector.<String>();
      
      public function ProjectileCollider()
      {
         super();
      }
   }
}

