package game.scenes.examples.customCharacter.states
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   
   public class SwimState extends CustomCharacterState
   {
      
      public function SwimState()
      {
         super();
         super.type = "swim";
      }
      
      override public function check() : Boolean
      {
         return node.waterCollider.isHit;
      }
      
      override public function start() : void
      {
         if(0.8 > node.waterCollider.densityHit)
         {
            node.fsmControl.setState("dive");
            return;
         }
         node.characterMotionControl.ignoreVelocityDirection = false;
         node.characterMotionControl.directionByVelocity = true;
         node.characterMovement.state = "ground";
         if(Math.abs(node.motion.velocity.x) >= node.characterMotionControl.swimSpeed)
         {
            super.updateStage = updateSwimming;
         }
         else
         {
            super.updateStage = updateTreading;
         }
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
         if(!node.waterCollider.isHit)
         {
            if(node.platformCollider.isHit)
            {
               transitionToPlatform();
               return;
            }
            if(!node.wallCollider.isHit)
            {
               fsmControl.setState("fall");
               return;
            }
         }
         else
         {
            if(node.waterCollider.surface)
            {
               if(node.platformCollider.isHit)
               {
                  transitionToPlatform();
                  return;
               }
               if(fsmControl.check("jump"))
               {
                  fsmControl.setState("jump");
                  return;
               }
            }
            if(!node.waterCollider.float)
            {
               fsmControl.setState("dive");
               return;
            }
            super.updateStage();
         }
      }
      
      public function updateSwimming() : void
      {
         if(node.waterCollider.surface)
         {
            if(Math.abs(node.motion.velocity.x) < node.characterMotionControl.swimSpeed)
            {
               super.updateStage = updateTreading;
            }
         }
      }
      
      public function updateTreading() : void
      {
         if(node.waterCollider.surface)
         {
            if(Math.abs(node.motion.velocity.x) >= node.characterMotionControl.swimSpeed)
            {
               super.updateStage = updateSwimming;
            }
         }
         else
         {
            super.updateStage = updateSwimming;
         }
      }
      
      public function transitionToPlatform() : void
      {
         var velXAbs:Number = Math.abs(node.motion.velocity.x);
         if(velXAbs >= node.characterMotionControl.runSpeed)
         {
            node.fsmControl.setState("run");
         }
         else if(velXAbs >= node.characterMotionControl.walkSpeed)
         {
            node.fsmControl.setState("walk");
         }
         else
         {
            node.fsmControl.setState("stand");
         }
      }
   }
}

