package game.scenes.con1.roofRace.Timer
{
   import game.systems.GameSystem;
   
   public class TimerSystem extends GameSystem
   {
      
      private const SECONDS_PER_MIN:uint = 60;
      
      private const NOON:uint = 12;
      
      public function TimerSystem()
      {
         super(TimerNode,updateNode);
      }
      
      public function updateNode(node:TimerNode, time:Number) : void
      {
         if(!node.timer.active)
         {
            if(node.timer.invalidate)
            {
               node.timer.display.text = node.timer.toString();
            }
            node.timer.invalidate = false;
            return;
         }
         node.timer.invalidate = false;
         var timeData:TimeData = node.timer.time;
         var endTime:TimeData = node.timer.endTime;
         timeData.miliseconds += time * node.timer.scale;
         var seconds:Number = Math.floor(timeData.miliseconds);
         if(node.timer.format == "timer" && node.timer.scale < 0)
         {
            if(timeData.minutes == 0 && timeData.hours == 0 && Math.abs(seconds) > Math.abs(timeData.seconds))
            {
               timesUp(node,new TimeData());
               node.timer.display.text = node.timer.toString();
               return;
            }
         }
         timeData.seconds += seconds;
         timeData.miliseconds -= seconds;
         var mins:Number = Math.floor(timeData.seconds / 60);
         timeData.minutes += mins;
         timeData.seconds -= mins * 60;
         var hours:Number = Math.floor(timeData.minutes / 60);
         timeData.hours += hours;
         timeData.minutes -= hours * 60;
         if(node.timer.format == "clock")
         {
            if(timeData.hours > 12)
            {
               timeData.hours -= 12;
            }
            if(timeData.hours <= 0)
            {
               timeData.hours += 12;
            }
         }
         if(endTime != null)
         {
            if(timeData.reachedTime(endTime,node.timer.scale > 0))
            {
               timesUp(node,endTime);
            }
         }
         node.timer.display.text = node.timer.toString();
      }
      
      private function timesUp(node:TimerNode, time:TimeData) : void
      {
         node.timer.active = false;
         node.timer.time.setTimeFromData(time);
         node.timer.timesUp.dispatch(node.timer);
      }
   }
}

