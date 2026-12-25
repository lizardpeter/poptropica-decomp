package game.scenes.shrink.carGame.states
{
   public class TopDownSpin extends TopDownDriverState
   {
      
      public function TopDownSpin()
      {
         super();
         super.type = "spin";
      }
      
      override public function update(time:Number) : void
      {
      }
      
      override public function start() : void
      {
         node.motionControl.moveToTarget = false;
         node.motionControl.lockInput = true;
         node.timeline.gotoAndPlay("spin");
         node.timeline.handleLabel("hitTop",resetDrivingAnimation);
      }
      
      override protected function resetDrivingAnimation() : void
      {
         node.motionControl.lockInput = false;
         if(node.motionControl.inputStateDown)
         {
            node.motionControl.moveToTarget = true;
         }
         super.resetDrivingAnimation();
      }
   }
}

