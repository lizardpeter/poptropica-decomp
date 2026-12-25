package game.scenes.con1.roofRace.Timer
{
   public class TimeData
   {
      
      public static const SIXTY:uint = 60;
      
      public var miliseconds:Number;
      
      public var seconds:int;
      
      public var minutes:int;
      
      public var hours:int;
      
      public function TimeData(seconds:Number = 0, minutes:int = 0, hours:int = 0)
      {
         super();
         setTimeData(seconds,minutes,hours);
      }
      
      public function setTimeData(seconds:Number = 0, minutes:int = 0, hours:int = 0) : void
      {
         var additionalMinutes:int = Math.min(seconds / 60);
         minutes += additionalMinutes;
         this.seconds = seconds % 60;
         miliseconds = seconds - additionalMinutes * 60 - this.seconds;
         hours += Math.min(minutes / 60);
         this.minutes = minutes % 60;
         this.hours = hours;
         trace(this.hours + " : " + this.minutes + " : " + this.seconds + " : " + this.miliseconds);
      }
      
      public function setTimeFromData(timeData:TimeData) : void
      {
         setTimeData(timeData.seconds,timeData.minutes,timeData.hours);
      }
      
      public function reachedTime(time:TimeData, forwards:Boolean) : Boolean
      {
         if(seconds >= time.seconds && minutes >= time.minutes && hours >= time.hours && forwards)
         {
            return true;
         }
         if(seconds <= time.seconds && minutes <= time.minutes && hours <= time.hours && !forwards)
         {
            return true;
         }
         return false;
      }
      
      public function toSeconds() : Number
      {
         return seconds + minutes * 60 + hours * 60 * 60 + miliseconds;
      }
   }
}

