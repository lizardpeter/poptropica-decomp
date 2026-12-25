package game.systems.motion
{
   import game.nodes.motion.SpatialToMouseNode;
   import game.systems.GameSystem;
   
   public class SpatialToMouseSystem extends GameSystem
   {
      
      public function SpatialToMouseSystem()
      {
         super(SpatialToMouseNode,updateNode);
         this._defaultPriority = 2;
      }
      
      private function updateNode(param1:SpatialToMouseNode, param2:Number) : void
      {
         if(param1.mouse.locked)
         {
            return;
         }
         if(param1.mouse.axis == null || param1.mouse.axis == "x")
         {
            param1.spatial.x = param1.mouse.container.mouseX;
         }
         if(param1.mouse.axis == null || param1.mouse.axis == "y")
         {
            param1.spatial.y = param1.mouse.container.mouseY;
         }
      }
   }
}

