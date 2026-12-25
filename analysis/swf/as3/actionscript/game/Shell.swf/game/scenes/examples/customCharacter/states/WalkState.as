package game.scenes.examples.customCharacter.states
{
   import game.components.animation.FSMControl;
   import game.util.CharUtils;
   
   public class WalkState extends CustomCharacterState
   {
      
      public function WalkState()
      {
         super();
         super.type = "walk";
      }
      
      override public function check() : Boolean
      {
         return Math.abs(node.motion.velocity.x) >= node.characterMotionControl.walkSpeed;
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
         if(node.motionControl.moveToTarget || !node.motionControl.inputActive)
         {
            if(fsmControl.check("jump"))
            {
               fsmControl.setState("jump");
               return;
            }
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
            if(fsmControl.check("run"))
            {
               fsmControl.setState("run");
               return;
            }
         }
         else if(fsmControl.hasType("skid"))
         {
            if(CharUtils.getFriction(node.entity) != null)
            {
               fsmControl.setState("skid");
            }
         }
         if(Math.abs(node.motion.velocity.x) < node.characterMotionControl.walkSpeed)
         {
            fsmControl.setState("stand");
            return;
         }
      }
   }
}

