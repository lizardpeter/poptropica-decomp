package game.systems.motion
{
   import game.components.motion.Destination;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.nodes.motion.MotionControlNode;
   import game.systems.GameSystem;
   
   public class MotionControlBaseSystem extends GameSystem
   {
      
      public function MotionControlBaseSystem()
      {
         super(MotionControlNode,updateNode);
         super._defaultPriority = 7;
      }
      
      private function updateNode(param1:MotionControlNode, param2:Number) : void
      {
         var _loc3_:Destination = null;
         var _loc5_:MotionTarget = param1.motionTarget;
         var _loc4_:MotionControl = param1.motionControl;
         if(_loc4_.forceTarget)
         {
            _loc4_.moveToTarget = !(_loc5_.targetReached && !_loc5_.hasNextTarget);
            _loc3_ = param1.destination;
            if(_loc3_)
            {
               if(_loc3_.active)
               {
                  if(!_loc3_.lockControl && (_loc4_.inputStateChange && _loc4_.inputStateDown))
                  {
                     _loc3_.interrupt = true;
                     return;
                  }
               }
            }
         }
         else if(!_loc4_.lockInput)
         {
            if(_loc4_.inputActive)
            {
               _loc4_.moveToTarget = true;
            }
            else
            {
               _loc4_.moveToTarget = false;
            }
         }
         param1.motionControlBase.accelerate = _loc4_.moveToTarget;
      }
   }
}

