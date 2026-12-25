package game.scenes.hub.arcade.systems
{
   import ash.tools.ListIteratingSystem;
   import engine.components.Id;
   import game.scenes.hub.arcade.Arcade;
   import game.scenes.hub.arcade.nodes.BallBounceNode;
   
   public class BallBounceSystem extends ListIteratingSystem
   {
      
      private var _scene:Arcade;
      
      public function BallBounceSystem($scene:Arcade)
      {
         super(BallBounceNode,updateNode);
         super._defaultPriority = 14;
         _scene = $scene;
      }
      
      private function updateNode($node:BallBounceNode, $time:Number) : void
      {
         if($node.entityIdList.entities.length > 0)
         {
            _scene.burstBalls(Id($node.entity.get(Id)).id);
         }
      }
   }
}

