package game.systems.motion
{
   import game.components.motion.AccelerateToTargetRotation;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.AccelerateToTargetRotationNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class AccelerateToTargetRotationSystem extends GameSystem
   {
      
      public function AccelerateToTargetRotationSystem()
      {
         super(AccelerateToTargetRotationNode,updateNode);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function updateNode(param1:AccelerateToTargetRotationNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:AccelerateToTargetRotation = param1.accelerateToTargetRotation;
         param1.motion.rotationAcceleration = 0;
         if(!_loc3_.lock)
         {
            _loc4_ = param1.motion.x;
            _loc5_ = param1.motion.y;
            _loc6_ = param1.spatial.rotation;
            _loc7_ = param1.motionTarget.targetDeltaX;
            _loc9_ = param1.motionTarget.targetDeltaY;
            _loc10_ = GeomUtils.radianToDegree(Math.atan2(_loc9_,_loc7_));
            _loc8_ = _loc6_ - _loc10_;
            if(_loc8_ < -180)
            {
               param1.spatial.rotation = _loc6_ + 360;
               _loc8_ += 360;
            }
            else if(_loc8_ >= 180)
            {
               param1.spatial.rotation = _loc6_ - 360;
               _loc8_ -= 360;
            }
            if(Math.abs(_loc8_) > _loc3_.deadZone)
            {
               if(_loc8_ > 0)
               {
                  param1.motion.rotationAcceleration = -_loc3_.rotationAcceleration;
               }
               else if(_loc8_ < 0)
               {
                  param1.motion.rotationAcceleration = _loc3_.rotationAcceleration;
               }
            }
         }
      }
   }
}

