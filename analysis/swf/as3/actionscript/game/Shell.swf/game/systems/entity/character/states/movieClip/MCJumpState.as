package game.systems.entity.character.states.movieClip
{
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.Creature;
   import game.data.animation.FrameData;
   
   public class MCJumpState extends MCState
   {
      
      private var _minXDistanceJumpSpin:Number;
      
      protected var _jumpFactorX:Number;
      
      protected var _jumpFactorY:Number;
      
      private const TRIGGER_LABEL:String = "trigger";
      
      protected const SLOPE_RANGE:Number = 0.5;
      
      public var jumpLabel:String = "jump";
      
      public var jumpSpinLabel:String = "jumpSpin";
      
      public function MCJumpState()
      {
         super();
         super.type = "jump";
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
         return -node.motionTarget.targetDeltaY > node.charMotionControl.inputDeadzoneY && Math.abs(-node.motionTarget.targetDeltaY / node.motionTarget.targetDeltaX) > 0.5;
      }
      
      override public function start() : void
      {
         node.charMotionControl.ignoreVelocityDirection = false;
         super.updateStage = this.updateCheckTrigger;
         if(node.fsmControl.check("swim"))
         {
            node.charMotionControl.jumpDampener = node.charMotionControl.jumpDampenerWater;
            if(!node.waterCollider.surface)
            {
               applyJumpVelocity(node,node.charMotionControl.jumpDampener);
               node.fsmControl.setState("dive");
               return;
            }
         }
         else
         {
            node.charMotionControl.jumpDampener = 1;
         }
         this.directionByInput();
         node.charMovement.state = "none";
         if(!node.entity.get(Creature))
         {
            if(Math.abs(node.motionTarget.targetDeltaX) > _minXDistanceJumpSpin)
            {
               this.setLabel(jumpSpinLabel);
               return;
            }
         }
         this.setLabel(jumpLabel);
      }
      
      override public function update(param1:Number) : void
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
         var _loc1_:CharacterMotionControl = node.charMotionControl;
         var _loc2_:FrameData = node.timeline.data.getPreviousLabel(node.timeline.currentIndex);
      }
      
      protected function applyJumpVelocity(param1:MCStateNode, param2:Number = 1) : void
      {
         var _loc4_:Number = param1.motionTarget.targetDeltaX / _jumpFactorX;
         var _loc3_:Number = param1.motionTarget.targetDeltaY / _jumpFactorY;
         if(Math.abs(_loc4_) > Math.abs(_loc3_))
         {
            _loc3_ = -Math.abs(_loc4_);
         }
         if(_loc4_ > 0.365)
         {
            _loc4_ = 0.365;
         }
         else if(_loc4_ < -0.365)
         {
            _loc4_ = -0.365;
         }
         if(_loc3_ < -1)
         {
            _loc3_ = -1;
         }
         else if(_loc3_ > -0.33)
         {
            _loc3_ = -0.33;
         }
         param1.motion.velocity.x = param1.charMotionControl.jumpVelocity * -_loc4_ * param2;
         param1.motion.velocity.y = param1.charMotionControl.jumpVelocity * -_loc3_ * param2;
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
            if(Math.abs(node.motion.velocity.x) > node.charMotionControl.runSpeed)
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

