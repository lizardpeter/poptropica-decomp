package game.systems.smartFox
{
   import ash.tools.ListIteratingSystem;
   import game.nodes.smartFox.SFSceneObjectNode;
   
   public class SFSceneObjectSystem extends ListIteratingSystem
   {
      
      public function SFSceneObjectSystem()
      {
         super(SFSceneObjectNode,updateNode);
         super._defaultPriority = 3;
      }
      
      private function updateNode(param1:SFSceneObjectNode, param2:Number) : void
      {
      }
   }
}

