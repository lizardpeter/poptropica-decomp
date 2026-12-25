package game.data
{
   import org.osflash.signals.Signal;
   
   public class TimedEvent
   {
      
      public var signal:Signal;
      
      public var counter:Number;
      
      public var delay:Number;
      
      public var repeatCount:int = 0;
      
      public var countByUpdate:Boolean = false;
      
      private var _currentCount:int;
      
      public var _running:Boolean = false;
      
      public function TimedEvent(param1:Number = 0, param2:int = 0, param3:Function = null, param4:Boolean = true)
      {
         super();
         signal = new Signal();
         this.delay = param1;
         this.repeatCount = param2;
         if(param3 != null)
         {
            if(param2 == 1)
            {
               signal.addOnce(param3);
            }
            else
            {
               signal.add(param3);
            }
         }
         if(param4)
         {
            this.start();
         }
      }
      
      public function get currentCount() : int
      {
         return _currentCount;
      }
      
      public function get running() : Boolean
      {
         return _running;
      }
      
      public function start() : void
      {
         _running = true;
         counter = delay;
      }
      
      public function stop() : void
      {
         _running = false;
      }
      
      public function fire() : void
      {
         if(repeatCount == 0)
         {
            counter = delay;
            signal.dispatch();
         }
         else
         {
            repeatCount = repeatCount - 1;
            _currentCount = _currentCount + 1;
            signal.dispatch();
            if(repeatCount > 0)
            {
               counter = delay;
            }
            else
            {
               _running = false;
            }
         }
      }
   }
}

