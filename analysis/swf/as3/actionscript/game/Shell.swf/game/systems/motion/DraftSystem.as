package game.systems.motion
{
   import flash.geom.Point;
   import game.nodes.motion.DraftNode;
   import game.systems.GameSystem;
   import game.util.PointUtils;
   
   public class DraftSystem extends GameSystem
   {
      
      public function DraftSystem()
      {
         super(DraftNode,updateNode);
      }
      
      private function updateNode(param1:DraftNode, param2:Number) : void
      {
         var _loc4_:Number = PointUtils.getRadiansOfTrajectory(param1.draft.motion.velocity) * 180 / 3.141592653589793 + 90;
         if(param1.draft.motion.velocity.equals(new Point()))
         {
            _loc4_ = 0;
         }
         var _loc3_:Number = _loc4_ - param1.sptial.rotation;
         if(_loc3_ > 180)
         {
            _loc3_ -= 360;
         }
         if(_loc3_ < -180)
         {
            _loc3_ += 360;
         }
         param1.motion.rotationVelocity = _loc3_ * param1.draft.gravityDampening;
      }
   }
}

