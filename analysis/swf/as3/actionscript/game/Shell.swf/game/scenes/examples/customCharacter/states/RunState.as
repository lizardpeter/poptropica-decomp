package game.scenes.examples.customCharacter.states
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   
   public class RunState extends CustomCharacterState
   {
      
      public function RunState()
      {
         super();
         super.type = "run";
      }
      
      override public function check() : Boolean
      {
         return Math.abs(node.motion.velocity.x) >= node.characterMotionControl.runSpeed;
      }
      
      override public function start() : void
      {
         super.setAnim(super.animationId);
         node.characterMotionControl.ignoreVelocityDirection = false;
         node.characterMotionControl.directionByVelocity = true;
         node.characterMovement.state = "ground";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         var fsmControl:FSMControl = node.fsmControl;
         if(fsmControl.check("hurt"))
         {
            fsmControl.setState("hurt");
            return;
         }
         if(fsmControl.check("fall"))
         {
            fsmControl.setState("fall");
            return;
         }
         if(fsmControl.check("jump") && (node.motionControl.moveToTarget || !node.motionControl.inputActive))
         {
            fsmControl.setState("jump");
            return;
         }
         var velXAbs:Number = Math.abs(node.motion.velocity.x);
         if(node.motionControl.moveToTarget)
         {
            if(fsmControl.check("duck"))
            {
               fsmControl.setState("duck");
               return;
            }
            if(fsmControl.check("push"))
            {
               fsmControl.setState("push");
               return;
            }
         }
         else if(fsmControl.hasType("skid"))
         {
            if(velXAbs >= node.characterMotionControl.skidSpeed)
            {
               fsmControl.setState("skid");
               return;
            }
         }
         if(velXAbs < charControl.runSpeed)
         {
            fsmControl.setState("walk");
            return;
         }
         if(velXAbs < charControl.walkSpeed)
         {
            fsmControl.setState("stand");
            return;
         }
      }
   }
}

