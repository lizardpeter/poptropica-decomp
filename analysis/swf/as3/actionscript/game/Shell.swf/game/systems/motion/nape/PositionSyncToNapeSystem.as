package game.systems.motion.nape
{
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.PositionSyncToNapeNode;
   import game.systems.GameSystem;
   
   public class PositionSyncToNapeSystem extends GameSystem
   {
      
      public function PositionSyncToNapeSystem()
      {
         super(PositionSyncToNapeNode,updateNode);
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function updateNode(param1:PositionSyncToNapeNode, param2:Number) : void
      {
         param1.motion.x = param1.napeMotion.body.position.x;
         param1.motion.y = param1.napeMotion.body.position.y;
         param1.motion.rotation = param1.napeMotion.body.rotation * 180 / 3.141592653589793;
      }
   }
}

