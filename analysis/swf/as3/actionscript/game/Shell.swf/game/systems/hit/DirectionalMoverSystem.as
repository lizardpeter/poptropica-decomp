package game.systems.hit
{
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.DirectionalMoverNode;
   import game.systems.GameSystem;
   
   public class DirectionalMoverSystem extends GameSystem
   {
      
      public function DirectionalMoverSystem()
      {
         super(DirectionalMoverNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 7;
      }
      
      public function updateNode(param1:DirectionalMoverNode, param2:Number) : void
      {
         var _loc3_:Number = Math.cos(param1.spatial.rotation * 3.141592653589793 / 180);
         var _loc4_:Number = -Math.sin(param1.spatial.rotation * 3.141592653589793 / 180);
         param1.mover.velocity = new Point(_loc3_ * param1.directionalMover.veloctiy,_loc4_ * param1.directionalMover.veloctiy);
         param1.mover.acceleration = new Point(_loc3_ * param1.directionalMover.acceleration,_loc4_ * param1.directionalMover.acceleration);
      }
   }
}

