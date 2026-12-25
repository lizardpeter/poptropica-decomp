package game.nodes.entity.collider
{
   import ash.core.Node;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.entity.collider.ItemCollider;
   
   public class ItemCollisionNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var motion:Motion;
      
      public var collider:ItemCollider;
      
      public function ItemCollisionNode()
      {
         super();
      }
   }
}

