package game.scenes.map.map.systems
{
   import game.scenes.map.map.nodes.BlimpNode;
   import game.systems.GameSystem;
   
   public class BlimpSystem extends GameSystem
   {
      
      public function BlimpSystem()
      {
         super(BlimpNode,updateNode);
         this._defaultPriority = 2;
      }
      
      private function updateNode(node:BlimpNode, time:Number) : void
      {
         var scale:Number = NaN;
         if(!node.blimp.timeline.playing)
         {
            if(node.spatial.scaleX < 0 && node.display.displayObject.parent.mouseX > node.spatial.x || node.spatial.scaleX > 0 && node.display.displayObject.parent.mouseX < node.spatial.x)
            {
               node.blimp.timeline.gotoAndPlay(0);
            }
         }
         if(node.target.forceTarget)
         {
            scale = node.spatial.scaleX > 0 ? 1 : -1;
            node.blimp.spatial.rotation = node.motion.velocity.x * 0.05 * scale;
         }
      }
   }
}

