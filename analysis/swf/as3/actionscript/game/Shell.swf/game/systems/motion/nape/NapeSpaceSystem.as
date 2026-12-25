package game.systems.motion.nape
{
   import ash.core.Engine;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.NapeSpaceNode;
   import game.systems.GameSystem;
   
   public class NapeSpaceSystem extends GameSystem
   {
      
      public function NapeSpaceSystem()
      {
         super(NapeSpaceNode,updateNode,null,nodeRemoved);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function updateNode(param1:NapeSpaceNode, param2:Number) : void
      {
         param1.napeSpace.space.step(param2);
         if(param1.napeSpace.debug != null)
         {
            param1.napeSpace.debug.clear();
            param1.napeSpace.debug.draw(param1.napeSpace.space);
            param1.napeSpace.debug.flush();
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(NapeSpaceNode);
      }
      
      private function nodeRemoved(param1:NapeSpaceNode) : void
      {
         param1.napeSpace.space.clear();
      }
   }
}

