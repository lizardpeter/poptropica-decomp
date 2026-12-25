package game.systems.entity.character
{
   import game.components.entity.collider.PlatformCollider;
   import game.components.motion.Destination;
   import game.components.motion.MotionControl;
   import game.nodes.entity.character.CharacterMotionControlNode;
   import game.systems.GameSystem;
   import game.util.PlatformUtils;
   
   public class CharacterMotionControlSystem extends GameSystem
   {
      
      public function CharacterMotionControlSystem()
      {
         super(CharacterMotionControlNode,updateNode);
         super._defaultPriority = 7;
      }
      
      private function updateNode(param1:CharacterMotionControlNode, param2:Number) : void
      {
         updateTarget(param1);
      }
      
      private function updateTarget(param1:CharacterMotionControlNode) : void
      {
         var _loc2_:Destination = null;
         var _loc3_:MotionControl = param1.motionControl;
         if(_loc3_.inputStateDown)
         {
            if(!PlatformUtils.isMobileOS)
            {
               param1.charMotionControl.allowAutoTarget = true;
            }
         }
         if(_loc3_.forceTarget)
         {
            _loc3_.moveToTarget = !param1.motionTarget.targetReached;
            _loc2_ = param1.destination;
            if(_loc2_)
            {
               if(_loc2_.active)
               {
                  if(!_loc2_.lockControl && (_loc3_.inputStateChange && _loc3_.inputStateDown))
                  {
                     _loc2_.interrupt = true;
                     if(_loc2_.ignorePlatformTarget && param1.platformCollider)
                     {
                        _loc2_.ignorePlatformTarget = false;
                        param1.platformCollider.ignoreNextHit = false;
                     }
                     return;
                  }
                  if(_loc3_.moveToTarget && _loc2_.ignorePlatformTarget)
                  {
                     checkPlatformObstruction(param1);
                  }
               }
               else if(_loc2_.ignorePlatformTarget && param1.platformCollider)
               {
                  _loc2_.ignorePlatformTarget = false;
                  param1.platformCollider.ignoreNextHit = false;
               }
            }
         }
         else if(!_loc3_.lockInput)
         {
            if(_loc3_.inputActive && !checkInputDeadzone(param1))
            {
               _loc3_.moveToTarget = true;
            }
            else
            {
               _loc3_.moveToTarget = false;
            }
         }
      }
      
      private function checkInputDeadzone(param1:CharacterMotionControlNode) : Boolean
      {
         if(Math.abs(param1.motionTarget.targetDeltaX) < param1.charMotionControl.inputDeadzoneX)
         {
            if(-param1.motionTarget.targetDeltaY < -param1.edge.rectangle.top && param1.motionTarget.targetDeltaY < param1.edge.rectangle.bottom)
            {
               return true;
            }
         }
         return false;
      }
      
      private function checkPlatformObstruction(param1:CharacterMotionControlNode) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:PlatformCollider = null;
         if(param1.motionTarget.minTargetDelta)
         {
            _loc3_ = 20;
            _loc4_ = 40;
            if(param1.motion.velocity.length < _loc3_)
            {
               _loc2_ = param1.entity.get(PlatformCollider);
               if(_loc2_ != null)
               {
                  _loc2_.ignoreNextHit = false;
                  if(Math.abs(param1.motionTarget.targetDeltaX) < param1.motionTarget.minTargetDelta.x)
                  {
                     if(param1.motionTarget.targetDeltaY > _loc4_)
                     {
                        _loc2_.ignoreNextHit = true;
                     }
                  }
               }
            }
         }
      }
   }
}

