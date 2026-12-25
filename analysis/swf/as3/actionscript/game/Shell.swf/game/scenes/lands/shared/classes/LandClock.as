package game.scenes.lands.shared.classes
{
   import flash.utils.getTimer;
   
   public class LandClock
   {
      
      public const minsPerDay:int = 30;
      
      public const ticksPerDay:int = 1800000;
      
      public const dayStartPercent:Number = 0.15;
      
      public const twilightPercent:Number = 0.6;
      
      private var startingTicks:int;
      
      public function LandClock()
      {
         super();
         this.resetTime();
      }
      
      public function resetTime() : void
      {
         this.startingTicks = 0.15 * this.ticksPerDay - getTimer();
      }
      
      public function advanceTime() : void
      {
         this.startingTicks += this.ticksPerDay / 24;
      }
      
      public function setStartTime(dayPct:Number) : void
      {
         this.startingTicks = dayPct * this.ticksPerDay - getTimer();
      }
      
      public function isTwilight() : Boolean
      {
         var pct:Number = this.getDayPercent();
         if(pct > 0.6 && pct < 0.7)
         {
            return true;
         }
         return false;
      }
      
      public function isNight() : Boolean
      {
         var pct:Number = this.getDayPercent();
         if(pct < 0 || pct > 0.6)
         {
            return true;
         }
         return false;
      }
      
      public function getDayPercent() : Number
      {
         return (this.startingTicks + getTimer()) % this.ticksPerDay / this.ticksPerDay;
      }
   }
}

