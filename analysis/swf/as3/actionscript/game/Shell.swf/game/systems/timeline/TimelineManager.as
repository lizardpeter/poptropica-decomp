package game.systems.timeline
{
   import ash.core.Entity;
   import game.components.entity.Parent;
   import game.components.timeline.Timeline;
   import game.data.animation.FrameEvent;
   import game.data.animation.LabelHandler;
   import game.util.EntityUtils;
   
   public class TimelineManager
   {
      
      private const FRAME_EVENT_PARENT:String = "parent";
      
      private const FRAME_EVENT_CHILD:String = "child";
      
      private const FRAME_EVENT_GOTOANDPLAY:String = "gotoAndPlay";
      
      private const FRAME_EVENT_GOTOANDSTOP:String = "gotoAndStop";
      
      private const FRAME_EVENT_PLAY:String = "play";
      
      private const FRAME_EVENT_STOP:String = "stop";
      
      public function TimelineManager()
      {
         super();
      }
      
      public function updateTimeline(param1:Timeline, param2:Entity) : void
      {
         param1.looped = false;
         if(!param1.lock)
         {
            if(param1.events.length > 0)
            {
               process(param1,param2);
            }
            else if(param1.playing)
            {
               if(param1.currentIndex != param1.nextIndex)
               {
                  setTimelineIndex(param1,param1.nextIndex);
               }
               process(param1,param2);
            }
            else if(param1.paused)
            {
               setTimelineIndex(param1,param1.currentIndex);
               process(param1,param2);
            }
         }
      }
      
      private function process(param1:Timeline, param2:Entity) : void
      {
         if(param1.events.length > 0)
         {
            handleFrameEvents(param1,param2);
         }
         if(param1.currentIndex != param1.nextIndex)
         {
            if(param1.nextIndex < param1.currentIndex)
            {
               param1.looped = true;
            }
            setTimelineIndex(param1,param1.nextIndex);
            process(param1,param2);
         }
         else if(param1.playing)
         {
            if(!param1.reverse)
            {
               param1.nextIndex++;
               if(param1.nextIndex >= param1.data.duration)
               {
                  param1.nextIndex = 0;
                  param1.looped = true;
               }
            }
            else
            {
               param1.nextIndex--;
               if(param1.nextIndex < 0)
               {
                  param1.nextIndex = param1.data.duration - 1;
                  param1.looped = true;
               }
            }
         }
      }
      
      private function setTimelineIndex(param1:Timeline, param2:Number) : void
      {
         if(param2 > -1 && param2 < param1.data.duration)
         {
            param1.currentFrameData = param1.data.getFrame(param2);
            param1.currentIndex = param1.nextIndex = param2;
            param1.events = param1.events.concat(param1.currentFrameData.events);
            param1.labels = param1.currentFrameData.label ? param1.labels.concat(param1.currentFrameData.label) : param1.labels;
            if(param2 == 0)
            {
               param1.labels.push("beginning");
            }
            if(param2 == param1.data.duration - 1)
            {
               param1.labels.push("ending");
            }
         }
      }
      
      private function handleFrameEvents(param1:Timeline, param2:Entity) : void
      {
         var _loc3_:uint = 0;
         _loc3_;
         while(_loc3_ < param1.events.length)
         {
            if(handleFrameEvent(param1.events[_loc3_],param1,param2))
            {
               param1.events.splice(_loc3_,1);
               _loc3_--;
            }
            _loc3_++;
         }
      }
      
      private function handleFrameEvent(param1:FrameEvent, param2:Timeline, param3:Entity) : Boolean
      {
         var _loc4_:Vector.<String> = undefined;
         var _loc5_:Entity = null;
         var _loc6_:Entity = null;
         var _loc7_:int = 0;
         var _loc8_:Timeline = null;
         if(param1.type == "gotoAndPlay")
         {
            gotoAndPlay(param1.args[0],param2);
            return true;
         }
         if(param1.type == "gotoAndStop")
         {
            gotoAndStop(param1.args[0],param2);
            return true;
         }
         if(param1.type == "stop")
         {
            stop(param2);
            return true;
         }
         if(param1.type == "play")
         {
            play(param2);
            return true;
         }
         if(param1.type == "child")
         {
            _loc4_ = param1.args[0];
            _loc5_ = param3;
            if(_loc4_ != null)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  if(_loc4_[_loc7_] == "parent")
                  {
                     _loc6_ = Parent(_loc5_.get(Parent)).parent;
                  }
                  else
                  {
                     _loc6_ = EntityUtils.getChildById(_loc5_,_loc4_[_loc7_]);
                  }
                  if(_loc6_ != null)
                  {
                     _loc5_ = _loc6_;
                  }
                  _loc7_++;
               }
               if(_loc5_ != null)
               {
                  _loc8_ = _loc5_.get(Timeline);
                  if(_loc8_ != null)
                  {
                     _loc8_.events.push(param1.args[1]);
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      private function gotoAndPlay(param1:*, param2:Timeline) : void
      {
         var _loc3_:int = -1;
         if(typeof param1 == "number")
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = param2.data.getLabelIndex(String(param1));
         }
         if(_loc3_ > -1)
         {
            param2.nextIndex = _loc3_;
            param2.playing = true;
         }
      }
      
      private function gotoAndStop(param1:*, param2:Timeline) : void
      {
         var _loc3_:int = -1;
         if(!isNaN(Number(param1)))
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = param2.data.getLabelIndex(String(param1));
         }
         if(_loc3_ > -1)
         {
            param2.nextIndex = _loc3_;
            param2.playing = false;
         }
      }
      
      private function play(param1:Timeline) : void
      {
         param1.playing = true;
      }
      
      private function stop(param1:Timeline) : void
      {
         param1.playing = false;
      }
      
      public function handleLabels(param1:Timeline) : void
      {
         var _loc4_:String = null;
         var _loc5_:LabelHandler = null;
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         if(!param1.lock)
         {
            if(param1.currentFrameData != null)
            {
               if(param1.labels != null)
               {
                  _loc2_ = 0;
                  while(_loc2_ < param1.labels.length)
                  {
                     _loc4_ = String(param1.labels[_loc2_]);
                     param1.labelReached.dispatch(_loc4_);
                     if(param1.labelHandlers)
                     {
                        _loc3_ = 0;
                        while(_loc3_ < param1.labelHandlers.length)
                        {
                           _loc5_ = param1.labelHandlers[_loc3_];
                           if(_loc4_ == _loc5_.label)
                           {
                              _loc5_.handler.call();
                              if(_loc5_.listenOnce)
                              {
                                 param1.labelHandlers.splice(_loc3_,1);
                                 _loc3_--;
                              }
                           }
                           _loc3_++;
                        }
                     }
                     _loc2_++;
                  }
               }
            }
         }
      }
   }
}

