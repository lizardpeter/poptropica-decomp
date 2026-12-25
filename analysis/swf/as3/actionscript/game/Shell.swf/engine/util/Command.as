package engine.util
{
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class Command
   {
      
      public function Command()
      {
         super();
      }
      
      public static function create(param1:Function, ... rest) : Function
      {
         var handler:Function = param1;
         var args:Array = rest;
         return function(... rest):*
         {
            return handler.apply(this,rest.concat(args));
         };
      }
      
      public static function callAfterDelay(param1:Function, param2:uint, ... rest) : Timer
      {
         var _loc4_:Timer = new Timer(param2,1);
         callWithTimer.apply(null,[param1,_loc4_].concat(rest));
         return _loc4_;
      }
      
      public static function callWithTimer(param1:Function, param2:Timer, ... rest) : void
      {
         var func:Function = param1;
         var timer:Timer = param2;
         var args:Array = rest;
         timer.addEventListener("timer",function(param1:Event):void
         {
            if(timer)
            {
               if(timer.running)
               {
                  func.apply(null,args);
               }
            }
            timer = null;
         });
         timer.start();
      }
   }
}

