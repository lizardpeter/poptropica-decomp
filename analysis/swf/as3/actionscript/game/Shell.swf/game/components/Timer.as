package game.components
{
   import ash.core.Component;
   import game.data.TimedEvent;
   
   public class Timer extends Component
   {
      
      public var timedEvents:Vector.<TimedEvent>;
      
      public var active:Boolean;
      
      public function Timer()
      {
         super();
         timedEvents = new Vector.<TimedEvent>();
      }
      
      public function addTimedEvent(param1:TimedEvent, param2:Boolean = false) : void
      {
         timedEvents.push(param1);
         active = true;
         if(param2)
         {
            param1.start();
         }
      }
   }
}

