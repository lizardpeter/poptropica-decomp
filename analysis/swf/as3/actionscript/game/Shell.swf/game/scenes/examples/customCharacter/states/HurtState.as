package game.scenes.examples.customCharacter.states
{
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionControl;
   import game.scenes.examples.customCharacter.CustomCharacterNode;
   
   public class HurtState extends CustomCharacterState
   {
      
      private const HAZARD_INTERVAL_WATER:Number = 1;
      
      public function HurtState()
      {
         super();
         super.type = "hurt";
      }
      
      override public function check() : Boolean
      {
         return node.hazardCollider.isHit;
      }
      
      override public function start() : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         var motionControl:MotionControl = node.motionControl;
         node.hazardCollider.isHit = false;
         charControl.spinSpeed = charControl.spinJumpRotation;
         charControl.spinning = true;
         charControl.spinEnd = false;
         charControl.ignoreVelocityDirection = true;
         motionControl.lockInput = true;
         motionControl.moveToTarget = false;
         node.characterMovement.state = "none";
         if(node.fsmControl.check("swim"))
         {
            if(node.hazardCollider.interval <= 0)
            {
               node.hazardCollider.interval = 1;
            }
            super.updateStage = updateWater;
         }
         else
         {
            super.updateStage = updateAir;
         }
      }
      
      override public function update(time:Number) : void
      {
         super.updateStage(node);
      }
      
      override public function exit() : void
      {
         node.motionControl.lockInput = false;
      }
      
      private function updateWater(node:CustomCharacterNode) : void
      {
         if(node.waterCollider.isHit)
         {
            if(node.motion.velocity.y >= 0)
            {
               if(node.platformCollider.isHit)
               {
                  node.fsmControl.setState("land");
                  return;
               }
            }
            if(node.hazardCollider.interval <= 0)
            {
               node.characterMotionControl.spinEnd = true;
               node.fsmControl.setState("swim");
               return;
            }
         }
         else
         {
            super.updateStage = updateAir;
            super.updateStage(node);
         }
      }
      
      private function updateAir(node:CustomCharacterNode) : void
      {
         node.characterMovement.state = "air";
         if(node.motion.velocity.y >= 0)
         {
            if(node.platformCollider.isHit || node.fsmControl.check("swim"))
            {
               node.fsmControl.setState("land");
               return;
            }
         }
      }
   }
}

