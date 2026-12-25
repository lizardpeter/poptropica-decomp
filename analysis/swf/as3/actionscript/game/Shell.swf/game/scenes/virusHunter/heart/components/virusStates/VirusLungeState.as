package game.scenes.virusHunter.heart.components.virusStates
{
   import ash.core.Entity;
   import game.scenes.virusHunter.heart.components.virusActions.LungeAttack;
   
   public class VirusLungeState extends QuadVirusState
   {
      
      private static const forwardPct:Number = 0.9;
      
      private static const backwardPct:Number = 0.5;
      
      private static const forwardTime:Number = 1;
      
      private static const backwardTime:Number = 2;
      
      private var startX:Number;
      
      private var startY:Number;
      
      private var lunge:LungeAttack;
      
      public function VirusLungeState(virus:Entity)
      {
         super(virus);
         lunge = new LungeAttack(virus);
         startX = spatial.x;
         startY = spatial.y;
      }
      
      override public function start() : void
      {
         doForwards();
      }
      
      override public function update(time:Number) : void
      {
         lunge.update(time);
      }
      
      public function doForwards() : void
      {
         quadVirus.targetPlayer();
         lunge.configure(spatial.rotation,220,0.6,0.9);
         lunge.start(forwardsDone);
      }
      
      public function doBackwards() : void
      {
         quadVirus.restoreArms();
         lunge.configure(spatial.rotation - 180,220,2,0.5);
         lunge.start(backwardsDone);
      }
      
      private function forwardsDone() : void
      {
         doBackwards();
      }
      
      private function backwardsDone() : void
      {
         spatial.x = startX;
         spatial.y = startY;
         if(onStateDone != null)
         {
            onStateDone(this);
         }
      }
   }
}

