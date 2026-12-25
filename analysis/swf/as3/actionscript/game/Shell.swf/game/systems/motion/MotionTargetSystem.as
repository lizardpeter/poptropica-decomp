package game.systems.motion
{
   import game.components.motion.MotionTarget;
   import game.nodes.motion.MotionTargetNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class MotionTargetSystem extends GameSystem
   {
      
      public function MotionTargetSystem()
      {
         super(MotionTargetNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:MotionTargetNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:MotionTarget = param1.motionTarget;
         if(param1.motion)
         {
            _loc3_ = param1.motion.x;
            _loc4_ = param1.motion.y;
         }
         else
         {
            _loc3_ = param1.spatial.x;
            _loc4_ = param1.spatial.y;
         }
         if(_loc5_.targetOffset != null)
         {
            _loc5_.targetDeltaX = _loc5_.targetX + _loc5_.targetOffset.x - _loc3_;
            _loc5_.targetDeltaY = _loc5_.targetY + _loc5_.targetOffset.y - _loc4_;
         }
         else
         {
            _loc5_.targetDeltaX = _loc5_.targetX - _loc3_;
            _loc5_.targetDeltaY = _loc5_.targetY - _loc4_;
         }
         if(_loc5_.checkReached)
         {
            _loc5_.targetReached = inRangeOfTarget(param1);
         }
      }
      
      private function inRangeOfTarget(param1:MotionTargetNode) : Boolean
      {
         var _loc2_:MotionTarget = param1.motionTarget;
         if(!isNaN(_loc2_.minTargetPreciseDelta))
         {
            return Utils.distance(param1.spatial.x,param1.spatial.y,_loc2_.targetX,_loc2_.targetY) < _loc2_.minTargetPreciseDelta;
         }
         if(_loc2_.minTargetDelta)
         {
            return Math.abs(_loc2_.targetDeltaX) < _loc2_.minTargetDelta.x && Math.abs(_loc2_.targetDeltaY) < _loc2_.minTargetDelta.y;
         }
         return false;
      }
   }
}

