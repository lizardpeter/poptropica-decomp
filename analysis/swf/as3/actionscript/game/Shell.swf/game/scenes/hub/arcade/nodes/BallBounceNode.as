package game.scenes.hub.arcade.nodes
{
   import ash.core.Node;
   import game.components.hit.Bounce;
   import game.components.hit.EntityIdList;
   
   public class BallBounceNode extends Node
   {
      
      public var entityIdList:EntityIdList;
      
      public var bounce:Bounce;
      
      public function BallBounceNode()
      {
         super();
      }
   }
}

