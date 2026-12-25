package game.scenes.con1.roofRace.Timer
{
   import ash.core.Component;
   import flash.text.TextField;
   import org.osflash.signals.Signal;
   
   public class Timer extends Component
   {
      
      public static const CLOCK:String = "clock";
      
      public static const TIMER:String = "timer";
      
      public var time:TimeData;
      
      public var endTime:TimeData;
      
      public var display:TextField;
      
      public var format:String;
      
      public var active:Boolean;
      
      public var scale:Number;
      
      public var timesUp:Signal;
      
      public var showMiliSeconds:Boolean;
      
      public var showHours:Boolean;
      
      public var invalidate:Boolean;
      
      public function Timer(display:TextField, format:* = "timer", scale:Number = 1, start:Boolean = true)
      {
         super();
         this.display = display;
         this.format = format;
         this.scale = scale;
         active = start;
         time = new TimeData();
         timesUp = new Signal(Timer);
         invalidate = true;
      }
      
      public function start() : void
      {
         active = true;
      }
      
      public function stop() : void
      {
         active = false;
      }
      
      public function setTime(seconds:Number = 0, minutes:uint = 0, hours:uint = 0) : void
      {
         time.setTimeData(seconds,minutes,hours);
         invalidate = true;
      }
      
      public function setEndTime(seconds:Number = 0, minutes:uint = 0, hours:uint = 0) : void
      {
         endTime.setTimeData(seconds,minutes,hours);
      }
      
      public function toString() : String
      {
         var string:String = "";
         var strHours:String = formatTimeToString(time.hours);
         var strMins:String = formatTimeToString(time.minutes);
         var strSecs:String = formatTimeToString(time.seconds);
         var strMili:String = formatTimeToString(int(time.miliseconds * 100));
         if(showHours)
         {
            string += strHours + ":";
         }
         string += strMins + ":" + strSecs;
         if(showMiliSeconds)
         {
            string += ":" + strMili;
         }
         return string;
      }
      
      private function formatTimeToString(time:int) : String
      {
         var str:String = null;
         if(time < 10)
         {
            str = "0" + time;
         }
         else
         {
            str = "" + time;
         }
         return str;
      }
   }
}

