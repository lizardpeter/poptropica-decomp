package game.managers
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import org.osflash.signals.Signal;
   
   public class WallClock
   {
      
      public static const DEFAULT_INTERVAL:Number = 600;
      
      public var chime:Signal;
      
      private var birth:Date;
      
      private var startInstant:int;
      
      private var lastInstant:int;
      
      private var lastTimestamp:Date;
      
      private var tickTimer:Timer;
      
      public function WallClock(param1:Number = 600)
      {
         super();
         var _loc2_:Number = param1 * 1000;
         chime = new Signal();
         tickTimer = new Timer(_loc2_);
         tickTimer.addEventListener("timer",onTickTimer);
         startClock();
      }
      
      public function get interval() : Number
      {
         return tickTimer.delay;
      }
      
      public function set interval(param1:Number) : void
      {
         tickTimer.delay = param1;
         tickTimer.reset();
         tickTimer.start();
      }
      
      public function get thisInstant() : uint
      {
         lastInstant = getTimer();
         return lastInstant;
      }
      
      public function get currentTimestamp() : Date
      {
         lastTimestamp = new Date();
         return lastTimestamp;
      }
      
      public function get age() : uint
      {
         return currentTimestamp.time - birth.time;
      }
      
      public function start() : void
      {
         tickTimer.start();
      }
      
      public function stop() : void
      {
         tickTimer.stop();
      }
      
      protected function startClock() : void
      {
         birth = new Date();
         startInstant = getTimer();
         tickTimer.start();
      }
      
      protected function onTickTimer(param1:TimerEvent) : void
      {
         chime.dispatch();
      }
   }
}

