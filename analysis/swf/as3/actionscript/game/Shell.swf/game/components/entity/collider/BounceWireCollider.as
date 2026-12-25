package game.components.entity.collider
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class BounceWireCollider extends Component
   {
      
      public var spread:Number;
      
      public var colliding:Boolean = false;
      
      public var collider:Entity;
      
      public function BounceWireCollider(param1:Number = 20)
      {
         super();
         this.spread = param1;
      }
   }
}

