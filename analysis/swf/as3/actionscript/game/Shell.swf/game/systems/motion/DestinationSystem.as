package game.systems.motion
{
   import game.components.entity.collider.PlatformCollider;
   import game.components.motion.Destination;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.motion.TargetEntity;
   import game.nodes.motion.DestinationNode;
   import game.systems.GameSystem;
   import game.util.DataUtils;
   
   public class DestinationSystem extends GameSystem
   {
      
      public function DestinationSystem()
      {
         super(DestinationNode,nodeUpdate,null,nodeRemoved);
         super._defaultPriority = 2;
      }
      
      private function nodeRemoved(param1:DestinationNode) : void
      {
         var _loc2_:Destination = param1.destination;
         _loc2_.onFinalReached.removeAll();
         _loc2_.onInterrupted.removeAll();
      }
      
      private function nodeUpdate(param1:DestinationNode, param2:Number) : void
      {
         var _loc6_:MotionTarget = null;
         var _loc4_:MotionControl = null;
         var _loc5_:int = 0;
         var _loc3_:Destination = param1.destination;
         if(_loc3_.active)
         {
            _loc6_ = param1.motionTarget;
            _loc4_ = param1.motionControl;
            if(_loc3_._activated)
            {
               _loc3_._activated = false;
               _loc4_.forceTarget = true;
               _loc6_.targetReached = false;
               if(_loc3_.lockControl)
               {
                  if(!_loc4_.lockInput)
                  {
                     _loc4_.lockInput = true;
                  }
                  else
                  {
                     _loc3_.lockControl = false;
                  }
               }
               if(_loc3_.useType == "path")
               {
                  _loc6_.checkReached = false;
                  param1.navigation.activate = true;
                  if(param1.targetEntity)
                  {
                     param1.targetEntity.active = false;
                  }
               }
               else if(_loc3_.useType == "target")
               {
                  _loc6_.checkReached = true;
                  _loc6_.hasNextTarget = true;
                  if(param1.navigation)
                  {
                     param1.navigation.active = false;
                  }
               }
               else
               {
                  trace("Error :: DestinationSystem :: Destination use type must be specified and valid, type: " + _loc3_.useType + " is invalid.");
               }
            }
            if(_loc3_.interrupt)
            {
               resetDestination(param1);
               _loc3_.onFinalReached.removeAll();
               _loc3_.onInterrupted.dispatch(param1.entity);
            }
            else if(_loc6_.targetReached)
            {
               if(!_loc6_.hasNextTarget || _loc3_.nextReachAsFinal)
               {
                  if(!checkValidStates(param1))
                  {
                     return;
                  }
                  if(_loc3_.checkDirection)
                  {
                     updateDirection(param1);
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.motionToZero.length)
                  {
                     param1.motion.zeroMotion(_loc3_.motionToZero[_loc5_]);
                     _loc5_++;
                  }
                  resetDestination(param1);
                  if(_loc3_.onInterrupted != null)
                  {
                     _loc3_.onInterrupted.removeAll();
                  }
                  _loc3_.onFinalReached.dispatch(param1.entity);
               }
            }
         }
      }
      
      private function checkValidStates(param1:DestinationNode) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc2_:Destination = param1.destination;
         if(_loc2_.validCharStates != null)
         {
            if(param1.fsmControl)
            {
               _loc3_ = int(_loc2_.validCharStates.length);
               if(_loc3_ > 0)
               {
                  _loc5_ = param1.fsmControl.state.type;
                  _loc4_ = 0;
                  while(_loc4_ < _loc3_)
                  {
                     if(_loc5_ == _loc2_.validCharStates[_loc4_])
                     {
                        return true;
                     }
                     _loc4_++;
                  }
                  return false;
               }
            }
         }
         return true;
      }
      
      private function updateDirection(param1:DestinationNode) : void
      {
         var _loc2_:Destination = param1.destination;
         var _loc3_:MotionControl = param1.motionControl;
         if(DataUtils.validString(_loc2_.directionFace))
         {
            if(param1.spatial.scaleX > 0 && _loc2_.directionFace == "right" || param1.spatial.scaleX < 0 && _loc2_.directionFace == "left")
            {
               param1.spatial.scaleX *= -1;
            }
            _loc2_.resetDirection();
         }
         else if(_loc2_.directionTarget)
         {
            if(_loc2_.directionTarget.x > param1.spatial.x)
            {
               if(param1.spatial.scaleX > 0)
               {
                  param1.spatial.scaleX *= -1;
               }
            }
            else if(_loc2_.directionTarget.x < param1.spatial.x)
            {
               if(param1.spatial.scaleX < 0)
               {
                  param1.spatial.scaleX *= -1;
               }
            }
         }
      }
      
      private function resetDestination(param1:DestinationNode) : void
      {
         var _loc2_:PlatformCollider = null;
         var _loc3_:TargetEntity = null;
         var _loc4_:Destination = param1.destination;
         _loc4_.active = false;
         _loc4_.interrupt = false;
         _loc4_.motionToZero.length = 0;
         _loc4_.resetDirection();
         _loc4_.validCharStates = new Vector.<String>();
         if(_loc4_.ignorePlatformTarget)
         {
            _loc4_.ignorePlatformTarget = false;
            _loc2_ = param1.entity.get(PlatformCollider);
            if(_loc2_)
            {
               _loc2_.ignoreNextHit = false;
            }
         }
         var _loc5_:MotionControl = param1.motionControl;
         _loc5_.forceTarget = false;
         _loc5_.moveToTarget = false;
         if(_loc4_.lockControl)
         {
            _loc4_.lockControl = false;
            _loc5_.lockInput = false;
         }
         if(_loc4_.useType == "path")
         {
            param1.navigation.active = false;
            _loc3_ = param1.targetEntity;
            if(_loc3_)
            {
               _loc3_.active = true;
               _loc5_.forceTarget = _loc3_.forceTarget;
            }
         }
         else if(_loc4_.useType == "target")
         {
         }
         _loc4_.useType = "";
         if(_loc4_.removeOnReset)
         {
            param1.entity.remove(Destination);
         }
      }
   }
}

