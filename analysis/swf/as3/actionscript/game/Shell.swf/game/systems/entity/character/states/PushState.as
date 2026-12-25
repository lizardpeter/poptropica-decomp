package game.systems.entity.character.states
{
   import game.components.animation.FSMControl;
   import game.data.animation.entity.character.Push;
   
   public class PushState extends CharacterState
   {
      
      public function PushState()
      {
         super();
         super.type = "push";
      }
      
      override public function check() : Boolean
      {
         return node.wallCollider.isHit;
      }
      
      override public function start() : void
      {
         super.setAnim(Push);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         if(node.spatial.scaleX < 0 && node.wallCollider.direction < 0 || node.spatial.scaleX > 0 && node.wallCollider.direction > 0)
         {
            node.spatial.scaleX *= -1;
         }
         if(node.wallCollider.isHit)
         {
            node.charMovement.state = "none";
         }
         else if(node.wallCollider.isPushing)
         {
            node.charMovement.state = "ground";
         }
      }
      
      override public function exit() : void
      {
         node.wallCollider.isHit = node.wallCollider.isPushing = false;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:FSMControl = node.fsmControl;
         if(_loc2_.check("hurt"))
         {
            _loc2_.setState("hurt");
         }
         else if(_loc2_.check("fall"))
         {
            _loc2_.setState("fall");
         }
         else if(node.motionControl.moveToTarget)
         {
            if(_loc2_.check("jump"))
            {
               _loc2_.setState("jump");
            }
            else if(_loc2_.check("duck"))
            {
               _loc2_.setState("duck");
            }
            else if(switchedDirection())
            {
               if(_loc2_.check("walk"))
               {
                  _loc2_.setState("walk");
               }
               else
               {
                  _loc2_.setState("stand");
               }
            }
         }
         else
         {
            node.motion.zeroMotion("x");
            _loc2_.setState("stand");
         }
      }
      
      private function switchedDirection() : Boolean
      {
         return super.node.motionTarget.targetDeltaX > 0 && super.node.wallCollider.direction < 0 || super.node.motionTarget.targetDeltaX < 0 && super.node.wallCollider.direction > 0;
      }
   }
}

