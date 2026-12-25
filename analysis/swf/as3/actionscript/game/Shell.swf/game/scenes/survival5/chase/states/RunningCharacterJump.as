package game.scenes.survival5.chase.states
{
   import engine.components.Motion;
   import flash.geom.Point;
   import game.data.animation.entity.character.poptropolis.HurdleJump;
   import game.scenes.survival5.chase.nodes.RunningCharacterStateNode;
   import game.util.MotionUtils;
   import game.util.SkinUtils;
   
   public class RunningCharacterJump extends RunningCharacterState
   {
      
      private var jumpHeight:Number = -0.7;
      
      private const TRIGGER_LABEL:String = "stop";
      
      private const SPIN_LABEL:String = "spin";
      
      public function RunningCharacterJump()
      {
         super();
         super.type = "jump";
      }
      
      override public function start() : void
      {
         node.motion.velocity.y = -750;
         node.motion.acceleration.y = 1830;
         setAnim(HurdleJump);
         super.updateStage = this.updateCheckTrigger;
         if(_uiHead && node.motionMaster.active)
         {
            SkinUtils.setEyeStates(_uiHead,"casual_still","forward");
         }
      }
      
      override public function check() : Boolean
      {
         switch(node.looperCollider.collisionType)
         {
            case "puddle":
               node.looperCollider.isHit = false;
               return false;
            case "bush":
               node.looperCollider.isHit = false;
               return false;
            default:
               node.fsmControl.setState("hurt");
               return true;
         }
      }
      
      override public function update(time:Number) : void
      {
         super.update(time);
         super.updateStage();
      }
      
      private function updateCheckTrigger() : void
      {
         var motion:Motion = null;
         if(node.primary.current is HurdleJump)
         {
            if(node.timeline.currentIndex >= node.primary.getLabelIndex("stop"))
            {
               super.updateStage = this.updateCheckFall;
               applyJumpVelocity(node,node.charMotionControl.jumpDampener);
               motion = node.motion;
               motion.acceleration = new Point(0,MotionUtils.GRAVITY);
            }
         }
      }
      
      protected function applyJumpVelocity(node:RunningCharacterStateNode, dampener:Number = 1) : void
      {
         node.motion.velocity.y = node.charMotionControl.jumpVelocity * -jumpHeight * dampener;
      }
      
      private function updateCheckFall() : void
      {
         if(node.motion.velocity.y >= 0)
         {
            super.updateStage = this.updateCheckLand;
            return;
         }
      }
      
      protected function updateCheckLand() : void
      {
         if(node.platformCollider.isHit)
         {
            node.fsmControl.setState("run");
            return;
         }
      }
   }
}

