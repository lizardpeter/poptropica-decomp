package game.scenes.virusHunter.heart.components.virusActions
{
   import ash.core.Entity;
   
   public class LungeAttack extends VirusAction
   {
      
      public var lungeDistance:Number = 200;
      
      public var lungeTime:Number = 1;
      
      public var midPercent:Number = 0.8;
      
      private var phaseTime:Number;
      
      public var cos:Number;
      
      public var sin:Number;
      
      public function LungeAttack(virus:Entity)
      {
         super(virus);
         cos = 1;
         sin = 0;
      }
      
      public function setDirection(direction:Number = 0) : void
      {
         cos = Math.cos(direction * 3.141592653589793 / 180);
         sin = Math.sin(direction * 3.141592653589793 / 180);
      }
      
      public function configure(direction:Number = 0, distance:Number = 200, timeTotal:Number = 1, midPercent:Number = 0.5) : void
      {
         cos = Math.cos(direction * 3.141592653589793 / 180);
         sin = Math.sin(direction * 3.141592653589793 / 180);
         lungeDistance = distance;
         lungeTime = timeTotal;
         this.midPercent = midPercent;
      }
      
      override public function start(doneFunc:Function = null) : void
      {
         super.start(doneFunc);
         motion.velocity.x = motion.velocity.y = 0;
         motion.previousAcceleration.x = motion.previousAcceleration.y = 0;
         motion.rotationVelocity = 0;
         phase = 1;
         doAccelerate();
      }
      
      override public function update(time:Number) : void
      {
         this.timer += time;
         if(phase == 1)
         {
            if(this.timer > phaseTime)
            {
               phase++;
               doSlow();
            }
         }
         else if(phase == 2)
         {
            if(this.timer > phaseTime)
            {
               motion.acceleration.x = motion.acceleration.y = 0;
               motion.previousAcceleration.x = motion.previousAcceleration.y = 0;
               motion.velocity.x = motion.velocity.y = 0;
               if(onActionDone != null)
               {
                  onActionDone();
               }
            }
         }
      }
      
      private function doAccelerate() : void
      {
         var a:Number = 2 * lungeDistance / (midPercent * lungeTime * lungeTime);
         motion.acceleration.x = a * cos;
         motion.acceleration.y = a * sin;
         phaseTime = midPercent * lungeTime;
         timer = 0;
      }
      
      private function doSlow() : void
      {
         var a:Number = 2 * lungeDistance / ((midPercent - 1) * lungeTime * lungeTime);
         motion.acceleration.x = a * cos;
         motion.acceleration.y = a * sin;
         phaseTime = (1 - midPercent) * lungeTime;
         timer = 0;
      }
   }
}

