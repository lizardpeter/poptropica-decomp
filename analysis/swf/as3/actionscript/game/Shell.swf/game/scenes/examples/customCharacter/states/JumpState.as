package game.scenes.examples.customCharacter.states
{
   import game.components.Viewport;
   import game.components.entity.character.CharacterMotionControl;
   import game.scenes.examples.customCharacter.CustomCharacterNode;
   
   public class JumpState extends CustomCharacterState
   {
      
      private var _minXDistanceJumpSpin:Number;
      
      protected var _jumpFactorX:Number;
      
      protected var _jumpFactorY:Number;
      
      private const TRIGGER_LABEL:String = "trigger";
      
      protected const SLOPE_RANGE:Number = 0.5;
      
      public function JumpState()
      {
         super();
         super.type = "jump";
      }
      
      override public function setViewport(viewPort:Viewport) : void
      {
         _minXDistanceJumpSpin = viewPort.width * 0.1;
         _jumpFactorX = viewPort.width * 0.5;
         _jumpFactorY = viewPort.height * 0.2;
      }
      
      override public function check() : Boolean
      {
         if(node.motionControl.moveToTarget)
         {
            if(checkRange())
            {
               return true;
            }
         }
         return false;
      }
      
      public function checkRange() : Boolean
      {
         return -node.motionTarget.targetDeltaY > node.characterMotionControl.inputDeadzoneY && Math.abs(-node.motionTarget.targetDeltaY / node.motionTarget.targetDeltaX) > 0.5;
      }
      
      override public function start() : void
      {
         node.characterMotionControl.ignoreVelocityDirection = false;
         super.updateStage = this.updateCheckTrigger;
         if(node.fsmControl.check("swim"))
         {
            node.characterMotionControl.jumpDampener = node.characterMotionControl.jumpDampenerWater;
            if(!node.waterCollider.surface)
            {
               applyJumpVelocity(node,node.characterMotionControl.jumpDampener);
               node.fsmControl.setState("dive");
               return;
            }
         }
         else
         {
            node.characterMotionControl.jumpDampener = 1;
         }
         this.directionByInput();
         node.characterMovement.state = "none";
         super.setAnim(super.animationId);
      }
      
      override public function update(time:Number) : void
      {
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.fsmControl.check("climb"))
         {
            node.fsmControl.setState("climb");
            return;
         }
         super.updateStage();
      }
      
      protected function updateCheckTrigger() : void
      {
         var characterMotionControl:CharacterMotionControl = node.characterMotionControl;
         node.characterMotionControl.ignoreVelocityDirection = true;
         super.updateStage = this.updateCheckFall;
         if(Math.abs(node.motionTarget.targetDeltaX) > _minXDistanceJumpSpin)
         {
            characterMotionControl.spinSpeed = characterMotionControl.spinJumpRotation;
            characterMotionControl.spinning = true;
            characterMotionControl.spinEnd = false;
            characterMotionControl.spinCount = 1;
         }
         applyJumpVelocity(node,characterMotionControl.jumpDampener);
         node.characterMovement.state = "air";
      }
      
      protected function applyJumpVelocity(node:CustomCharacterNode, dampener:Number = 1) : void
      {
         var xFactor:Number = node.motionTarget.targetDeltaX / _jumpFactorX;
         var yFactor:Number = node.motionTarget.targetDeltaY / _jumpFactorY;
         if(Math.abs(xFactor) > Math.abs(yFactor))
         {
            yFactor = -Math.abs(xFactor);
         }
         if(xFactor > 0.365)
         {
            xFactor = 0.365;
         }
         else if(xFactor < -0.365)
         {
            xFactor = -0.365;
         }
         if(yFactor < -1)
         {
            yFactor = -1;
         }
         else if(yFactor > -0.33)
         {
            yFactor = -0.33;
         }
         node.motion.velocity.x = node.characterMotionControl.jumpVelocity * -xFactor * dampener;
         node.motion.velocity.y = node.characterMotionControl.jumpVelocity * -yFactor * dampener;
         super.directionByVelocity();
      }
      
      private function updateCheckFall() : void
      {
         if(node.motion.velocity.y >= 0)
         {
            super.updateStage = this.updateCheckLand;
            updateCheckLand();
            return;
         }
         move();
      }
      
      protected function updateCheckLand() : void
      {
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
            node.fsmControl.setState("land");
            return;
         }
         if(node.motion.velocity.y < 0 && node.fsmControl.check("fall"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         move();
      }
      
      protected function move() : void
      {
      }
      
      private function directionByInput() : void
      {
         if(node.motionTarget.targetDeltaX > 0)
         {
            node.spatial.scaleX = -node.spatial.scale;
         }
         else if(node.motionTarget.targetDeltaX < 0)
         {
            node.spatial.scaleX = node.spatial.scale;
         }
      }
   }
}

