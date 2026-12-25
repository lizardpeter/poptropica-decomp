package game.scenes.virusHunter.heart.components.virusStates
{
   import ash.core.Entity;
   
   public class VirusAttackState extends QuadVirusState
   {
      
      private static const ATTACKING:int = 2;
      
      private static const RESTORE:int = 3;
      
      private var timer:Number;
      
      private var phase:int;
      
      public function VirusAttackState(virus:Entity)
      {
         super(virus);
      }
      
      override public function start() : void
      {
         doAttack();
      }
      
      override public function update(time:Number) : void
      {
         timer += time;
         if(phase == 2)
         {
            if(timer > 4)
            {
               attackDone();
            }
         }
         else if(timer > 1)
         {
            restoreDone();
         }
      }
      
      public function doAttack() : void
      {
         phase = 2;
         timer = 0;
         this.quadVirus.targetPlayer();
      }
      
      private function attackDone() : void
      {
         this.quadVirus.setArmMode(16);
         phase = 3;
         timer = 0;
      }
      
      private function restoreDone() : void
      {
         if(onStateDone != null)
         {
            onStateDone(this);
         }
      }
   }
}

