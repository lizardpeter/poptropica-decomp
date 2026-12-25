package game.systems.motion.nape
{
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.NapeSyncToPositionNode;
   import game.systems.GameSystem;
   import nape.phys.Body;
   
   public class NapeSyncToPositionSystem extends GameSystem
   {
      
      public function NapeSyncToPositionSystem()
      {
         super(NapeSyncToPositionNode,updateNode);
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function updateNode(param1:NapeSyncToPositionNode, param2:Number) : void
      {
         var _loc3_:Body = param1.napeMotion.body;
         _loc3_.position.x = param1.motion.x;
         _loc3_.position.y = param1.motion.y;
         _loc3_.rotation = param1.motion.rotation * 180 / 3.141592653589793;
         _loc3_.velocity.x = param1.motion.velocity.x;
         _loc3_.velocity.y = param1.motion.velocity.y;
      }
   }
}

