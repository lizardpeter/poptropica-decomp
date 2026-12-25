package game.scenes.examples.customCharacter.states
{
   import game.components.entity.character.CharacterMotionControl;
   
   public class FallState extends CustomCharacterState
   {
      
      public function FallState()
      {
         super();
         super.type = "fall";
      }
      
      override public function check() : Boolean
      {
         return !node.platformCollider.isHit;
      }
      
      override public function start() : void
      {
         node.characterMotionControl.ignoreVelocityDirection = true;
         node.characterMovement.state = "air";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.motionControl.moveToTarget = false;
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.fsmControl.check("climb"))
         {
            node.motionControl.moveToTarget = false;
            node.fsmControl.setState("climb");
            return;
         }
         if(node.platformCollider.isHit)
         {
            if(Math.abs(node.motion.velocity.x) > node.characterMotionControl.runSpeed)
            {
               super.directionByVelocity();
            }
            node.fsmControl.setState("land");
            return;
         }
         if(node.fsmControl.check("swim"))
         {
            node.motionControl.moveToTarget = false;
            node.fsmControl.setState("land");
            return;
         }
      }
   }
}

