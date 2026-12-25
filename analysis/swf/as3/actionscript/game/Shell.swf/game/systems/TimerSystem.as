package game.systems
{
   import game.components.Timer;
   import game.data.TimedEvent;
   import game.nodes.TimerNode;
   
   public class TimerSystem extends GameSystem
   {
      
      public function TimerSystem()
      {
         super(TimerNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(param1:TimerNode, param2:Number) : void
      {
         var _loc4_:* = null;
         var _loc5_:int = 0;
         var _loc3_:Timer = param1.timer;
         if(_loc3_.active)
         {
            _loc3_.active = false;
            if(_loc3_.timedEvents.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.timedEvents.length)
               {
                  if(updateTimer(_loc3_.timedEvents[_loc5_],param2))
                  {
                     _loc3_.active = true;
                  }
                  else
                  {
                     _loc3_.timedEvents.splice(_loc5_,1);
                     _loc5_--;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      private function updateTimer(param1:TimedEvent, param2:Number) : Boolean
      {
         if(param1.running)
         {
            if(!param1.countByUpdate)
            {
               param1.counter -= param2;
            }
            else
            {
               param1.counter--;
            }
            if(param1.counter <= 0)
            {
               param1.fire();
            }
            return param1.running;
         }
         return true;
      }
   }
}

