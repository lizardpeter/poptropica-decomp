package game.systems.motion
{
   import game.nodes.motion.EdgeNode;
   import game.systems.GameSystem;
   
   public class EdgeSystem extends GameSystem
   {
      
      public function EdgeSystem()
      {
         super(EdgeNode,updateNode,nodeAdded);
         this._defaultPriority = 93;
      }
      
      private function updateNode(param1:EdgeNode, param2:Number) : void
      {
         this.setScaledEdge(param1);
      }
      
      private function nodeAdded(param1:EdgeNode) : void
      {
         this.setScaledEdge(param1);
      }
      
      private function setScaledEdge(param1:EdgeNode) : void
      {
         if(param1.display.displayObject)
         {
            param1.edge.scaleX = param1.display.displayObject.scaleX;
            param1.edge.scaleY = param1.display.displayObject.scaleY;
         }
      }
   }
}

