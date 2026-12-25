package game.systems.entity.character.states
{
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Climb;
   import game.data.animation.entity.character.ClimbDown;
   
   public class ClimbState extends CharacterState
   {
      
      private var _climbChange:Boolean = false;
      
      public function ClimbState()
      {
         super();
         super.type = "climb";
      }
      
      override public function check() : Boolean
      {
         return node.climbCollider.isHit;
      }
      
      override public function start() : void
      {
         super.setAnim(Climb);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMovement.state = "climb";
         node.motion.zeroMotion("x");
         node.motion.zeroMotion("y");
         node.motion.friction.x = 0;
         node.motion.y -= 5;
         if(node.charMotionControl.spinning)
         {
            node.charMotionControl.spinSpeed = node.charMotionControl.spinLandRotation;
            node.charMotionControl.spinEnd = true;
         }
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.climbCollider.isHit)
         {
            if(node.motion.velocity.y < 0 && node.motion.acceleration.y >= 0)
            {
               _loc2_.climbingUp = true;
               super.setAnim(Climb);
            }
            else if(node.motion.velocity.y > 0)
            {
               _loc2_.climbingUp = false;
               super.setAnim(ClimbDown);
            }
            else
            {
               _loc2_.climbingUp = false;
            }
         }
         else
         {
            node.fsmControl.setState("fall");
         }
      }
   }
}

