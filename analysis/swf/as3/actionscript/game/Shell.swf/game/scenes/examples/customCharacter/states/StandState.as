package game.scenes.examples.customCharacter.states
{
   import game.components.entity.character.CharacterMotionControl;
   
   public class StandState extends CustomCharacterState
   {
      
      public function StandState()
      {
         super();
         super.type = "stand";
      }
      
      override public function start() : void
      {
         super.setAnim(super.animationId);
         node.characterMotionControl.ignoreVelocityDirection = false;
         node.characterMovement.state = "ground";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.fsmControl.check("fall"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         if(node.motionControl.moveToTarget)
         {
            if(node.fsmControl.check("jump"))
            {
               node.motion.zeroMotion("x");
               node.fsmControl.setState("jump");
               return;
            }
            if(node.fsmControl.check("duck"))
            {
               node.fsmControl.setState("duck");
               return;
            }
            if(node.fsmControl.check("push"))
            {
               node.fsmControl.setState("push");
               return;
            }
            if(node.fsmControl.check("walk"))
            {
               node.fsmControl.setState("walk");
               return;
            }
         }
      }
   }
}

