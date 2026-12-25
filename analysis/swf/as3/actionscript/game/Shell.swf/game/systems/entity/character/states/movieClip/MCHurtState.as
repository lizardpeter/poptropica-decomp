package game.systems.entity.character.states.movieClip
{
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionControl;
   import game.nodes.entity.character.CharacterStateNode;
   
   public class MCHurtState extends MCState
   {
      
      public var hurtLabel:String = "hurt";
      
      private const HAZARD_INTERVAL_WATER:Number = 1;
      
      public function MCHurtState()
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
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         var _loc1_:MotionControl = node.motionControl;
         node.hazardCollider.isHit = false;
         _loc2_.spinSpeed = _loc2_.spinJumpRotation;
         _loc2_.spinning = true;
         _loc2_.spinEnd = false;
         this.setLabel(this.hurtLabel);
         _loc2_.ignoreVelocityDirection = true;
         _loc1_.lockInput = true;
         _loc1_.moveToTarget = false;
         node.charMovement.state = "none";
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
      
      override public function update(param1:Number) : void
      {
         super.updateStage(node);
      }
      
      override public function exit() : void
      {
         node.motionControl.lockInput = false;
      }
      
      private function updateWater(param1:CharacterStateNode) : void
      {
         if(param1.waterCollider.isHit)
         {
            if(param1.motion.velocity.y >= 0)
            {
               if(param1.platformCollider.isHit)
               {
                  param1.fsmControl.setState("land");
                  return;
               }
            }
            if(param1.hazardCollider.interval <= 0)
            {
               param1.charMotionControl.spinEnd = true;
               param1.fsmControl.setState("swim");
               return;
            }
         }
         else
         {
            super.updateStage = updateAir;
            super.updateStage(param1);
         }
      }
      
      private function updateAir(param1:CharacterStateNode) : void
      {
         param1.charMovement.state = "air";
         if(param1.motion.velocity.y >= 0)
         {
            if(param1.platformCollider.isHit || param1.fsmControl.check("swim"))
            {
               param1.fsmControl.setState("land");
               return;
            }
         }
      }
   }
}

