package game.scenes.examples.customCharacter.states
{
   import game.components.entity.character.CharacterMotionControl;
   import game.scenes.examples.customCharacter.CustomCharacterNode;
   import game.util.Utils;
   
   public class LandState extends CustomCharacterState
   {
      
      private var _transitionTo:String = "";
      
      public function LandState()
      {
         super();
         super.type = "land";
      }
      
      override public function start() : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         if(node.platformCollider.isHit)
         {
            if(node.fsmControl.check("duck"))
            {
               node.fsmControl.setState("duck");
               return;
            }
            if(charControl.spinning)
            {
               if(!node.motionControl.moveToTarget)
               {
                  node.motion.friction.x = charControl.frictionStop;
               }
               charControl.spinSpeed = charControl.spinLandRotation * Utils.getCharge(charControl.spinSpeed);
               charControl.spinEnd = true;
               super.updateStage = this.updateSpin;
            }
            else
            {
               if(!node.fsmControl.check("jump"))
               {
                  if(node.fsmControl.check("run"))
                  {
                     node.fsmControl.setState("run");
                     return;
                  }
                  if(node.fsmControl.check("walk"))
                  {
                     node.fsmControl.setState("walk");
                     return;
                  }
               }
               node.motion.friction.x = charControl.frictionStop;
               super.updateStage = this.updateAnimEnd;
            }
         }
         else if(node.fsmControl.check("swim"))
         {
            if(charControl.spinning)
            {
               charControl.spinSpeed = charControl.spinLandRotation * Utils.getCharge(charControl.spinSpeed);
               charControl.spinEnd = true;
               super.updateStage = this.updateSpin;
            }
            else
            {
               super.updateStage = this.updateAnimEnd;
            }
         }
         charControl.ignoreVelocityDirection = true;
         node.characterMovement.state = "none";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(!node.platformCollider.isHit && !node.fsmControl.check("swim"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         super.updateStage(node);
      }
      
      private function updateAnimEnd(node:CustomCharacterNode) : void
      {
         if(node.waterCollider && node.waterCollider.isHit)
         {
            node.fsmControl.setState("swim");
         }
         else
         {
            node.fsmControl.setState("stand");
         }
      }
      
      private function updateSpin(node:CustomCharacterNode) : void
      {
         if(node.characterMotionControl.spinStopped)
         {
            if(node.platformCollider.isHit)
            {
               if(node.motionControl.moveToTarget)
               {
                  if(node.fsmControl.check("duck"))
                  {
                     node.fsmControl.setState("duck");
                     return;
                  }
                  if(node.fsmControl.check("run"))
                  {
                     node.fsmControl.setState("run");
                     return;
                  }
                  if(node.fsmControl.check("walk"))
                  {
                     node.fsmControl.setState("walk");
                     return;
                  }
               }
               super.updateStage = updateAnimEnd;
            }
            else if(node.fsmControl.check("swim"))
            {
               super.updateStage = updateAnimEnd;
            }
         }
      }
   }
}

