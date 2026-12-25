package game.util
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.components.timeline.TimelineMaster;
   import game.components.timeline.TimelineMasterVariable;
   import game.data.animation.FrameData;
   import game.data.animation.FrameEvent;
   import game.data.animation.LabelHandler;
   import game.systems.timeline.TimelineVariableSystem;
   
   public class TimelineUtils
   {
      
      public static const DIVDER:String = ",";
      
      public static const PROPERTY:String = ".";
      
      public static const FRAME_EVENT_CHILD:String = "child";
      
      public static const FRAME_EVENT_GOTOAND:String = "gotoAnd";
      
      public static const FRAME_EVENT_GOTOANDPLAY:String = "gotoAndPlay";
      
      public static const FRAME_EVENT_GOTOANDSTOP:String = "gotoAndStop";
      
      public static const FRAME_EVENT_PLAY:String = "play";
      
      public static const FRAME_EVENT_STOP:String = "stop";
      
      public function TimelineUtils()
      {
         super();
      }
      
      public static function onLabel(param1:Entity, param2:String, param3:Function, param4:Boolean = true) : void
      {
         var _loc5_:Timeline = param1.get(Timeline);
         if(_loc5_)
         {
            _loc5_.labelHandlers.push(new LabelHandler(param2,param3,param4));
         }
      }
      
      public static function resetAll(param1:Entity, param2:Boolean = true) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Timeline = param1.get(Timeline);
         if(_loc4_)
         {
            _loc4_.reset(param2);
         }
         var _loc3_:Children = param1.get(Children);
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.children.length)
            {
               resetAll(_loc3_.children[_loc5_] as Entity,param2);
               _loc5_++;
            }
         }
      }
      
      public static function playAll(param1:Entity) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Timeline = param1.get(Timeline);
         if(_loc3_ != null)
         {
            _loc3_.playing = true;
         }
         var _loc2_:Children = param1.get(Children);
         if(_loc2_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.children.length)
            {
               playAll(_loc2_.children[_loc4_]);
               _loc4_++;
            }
         }
      }
      
      public static function stopAll(param1:Entity) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Timeline = param1.get(Timeline);
         if(_loc3_ != null)
         {
            _loc3_.playing = false;
         }
         var _loc2_:Children = param1.get(Children);
         if(_loc2_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.children.length)
            {
               playAll(_loc2_.children[_loc4_]);
               _loc4_++;
            }
         }
      }
      
      public static function getChildClip(param1:Entity, param2:String) : Entity
      {
         var _loc5_:Number = NaN;
         var _loc6_:Entity = null;
         var _loc4_:String = null;
         var _loc3_:Vector.<Entity> = param1.get(Children).children;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc5_];
            if(_loc6_.has(TimelineClip))
            {
               _loc4_ = _loc6_.get(TimelineClip).mc.name;
               if(_loc4_ == param2)
               {
                  return _loc6_;
               }
            }
            _loc5_++;
         }
         return null;
      }
      
      public static function convertAllClips(param1:DisplayObject, param2:Entity = null, param3:Group = null, param4:Boolean = true, param5:int = 32, param6:Entity = null) : Entity
      {
         var _loc8_:Entity = null;
         var _loc9_:Entity = null;
         var _loc10_:int = 0;
         var _loc7_:DisplayObject = null;
         if(param1 is MovieClip)
         {
            if(param3 == null)
            {
               param3 = EntityUtils.getOwningGroup(param2);
               if(param3 == null)
               {
                  trace("Error :: TimelineUtils :: convertAllClips :: If group is not specified parentEntity must have OwningGroup");
                  return null;
               }
            }
            if(MovieClip(param1).totalFrames > 1)
            {
               _loc8_ = TimelineUtils.convertClip(MovieClip(param1),param3,param6,param2,param4,param5);
            }
            _loc10_ = int(MovieClip(param1).numChildren);
            if(_loc10_ > 0)
            {
               _loc10_;
               while(_loc10_ > 0)
               {
                  _loc7_ = DisplayObject(MovieClip(param1).getChildAt(_loc10_ - 1));
                  if(_loc8_)
                  {
                     _loc9_ = TimelineUtils.convertAllClips(_loc7_,_loc8_,param3,param4,param5);
                  }
                  else
                  {
                     _loc9_ = TimelineUtils.convertAllClips(_loc7_,param2,param3,param4,param5);
                  }
                  _loc10_--;
               }
            }
            return _loc8_ != null ? _loc8_ : _loc9_;
         }
         return null;
      }
      
      public static function convertFirstTimeline(param1:DisplayObject, param2:Entity, param3:Entity = null, param4:Boolean = true, param5:int = 32) : Entity
      {
         var _loc8_:int = 0;
         var _loc6_:DisplayObject = null;
         var _loc7_:Entity = null;
         var _loc9_:uint = 0;
         if(param1 is MovieClip)
         {
            if(MovieClip(param1).totalFrames > 1)
            {
               return TimelineUtils.convertClip(MovieClip(param1),null,param2,param3,param4,param5);
            }
            _loc8_ = int(MovieClip(param1).numChildren);
            if(_loc8_ > 0)
            {
               _loc9_ = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  _loc6_ = DisplayObject(MovieClip(param1).getChildAt(_loc9_));
                  _loc7_ = TimelineUtils.convertFirstTimeline(_loc6_,param2,param3,param4,param5);
                  if(_loc7_)
                  {
                     return _loc7_;
                  }
                  _loc9_++;
               }
            }
         }
         return null;
      }
      
      public static function convertClip(param1:MovieClip, param2:Group = null, param3:Entity = null, param4:Entity = null, param5:Boolean = true, param6:int = 32) : Entity
      {
         if(param3 == null)
         {
            param3 = new Entity();
            if(param2 != null)
            {
               param2.addEntity(param3);
            }
         }
         var _loc8_:Timeline = param3.get(Timeline);
         if(!_loc8_)
         {
            _loc8_ = new Timeline();
            param3.add(_loc8_);
         }
         TimelineUtils.parseMovieClip(_loc8_,param1);
         param1.gotoAndStop(1);
         _loc8_.reset(param5);
         if(param6 != 32)
         {
            if(param2.getSystem(TimelineVariableSystem) == null)
            {
               param2.addSystem(new TimelineVariableSystem());
            }
            param3.remove(TimelineMaster);
            param3.add(new TimelineMasterVariable(param6));
         }
         else
         {
            param3.remove(TimelineMasterVariable);
            if(!param3.has(TimelineMaster))
            {
               param3.add(new TimelineMaster());
            }
         }
         var _loc7_:TimelineClip = param3.get(TimelineClip);
         if(!_loc7_)
         {
            _loc7_ = new TimelineClip(param1);
            param3.add(_loc7_);
         }
         else
         {
            _loc7_.mc = param1;
         }
         if(!param3.has(Sleep) && !param4)
         {
            param3.add(new Sleep());
         }
         if(!param3.has(Id))
         {
            param3.add(new Id(param1.name));
         }
         if(param4)
         {
            EntityUtils.addParentChild(param3,param4);
         }
         return param3;
      }
      
      public static function parseMovieClip(param1:Timeline, param2:MovieClip) : void
      {
         var _loc3_:FrameData = null;
         var _loc6_:FrameLabel = null;
         var _loc4_:Vector.<FrameData> = new Vector.<FrameData>();
         var _loc5_:uint = 0;
         while(_loc5_ < param2.totalFrames)
         {
            _loc3_ = new FrameData();
            _loc3_.index = _loc5_;
            _loc4_.push(_loc3_);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < param2.currentLabels.length)
         {
            _loc6_ = param2.currentLabels[_loc5_];
            TimelineUtils.parseLabel(_loc4_[_loc6_.frame - 1],StringUtil.removeWhiteSpace(_loc6_.name));
            _loc5_++;
         }
         param1.data.frames = _loc4_;
         param1.data.duration = param2.totalFrames;
      }
      
      public static function parseLabel(param1:FrameData, param2:String, param3:int = 0) : void
      {
         var _loc4_:String = null;
         var _loc6_:* = null;
         var _loc5_:int = param2.indexOf(",",param3);
         if(_loc5_ > 0)
         {
            _loc4_ = param2.substring(param3,_loc5_);
            TimelineUtils.addType(param1,_loc4_);
            TimelineUtils.parseLabel(param1,param2,_loc5_ + 1);
         }
         else
         {
            _loc4_ = param2.substring(param3);
            TimelineUtils.addType(param1,_loc4_);
         }
      }
      
      public static function moveTimelineToRandomFrame(param1:Timeline, param2:Boolean = true) : void
      {
         var _loc3_:int = Math.random() * param1.data.duration;
         if(param2)
         {
            param1.gotoAndPlay(_loc3_);
         }
         else
         {
            param1.gotoAndStop(_loc3_);
         }
      }
      
      private static function addType(param1:FrameData, param2:String) : void
      {
         var _loc3_:FrameEvent = TimelineUtils.convertLabelToFrameEvent(param2);
         if(_loc3_)
         {
            param1.addEvent(_loc3_);
         }
         else
         {
            param1.label = param2;
         }
      }
      
      private static function convertLabelToFrameEvent(param1:String) : FrameEvent
      {
         var _loc8_:FrameEvent = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc7_:Number = NaN;
         var _loc3_:String = null;
         var _loc4_:Vector.<String> = undefined;
         if(param1.indexOf(".") != -1)
         {
            _loc3_ = param1;
            _loc8_ = new FrameEvent();
            _loc8_.type = "child";
            _loc4_ = new Vector.<String>();
            while(_loc3_.indexOf(".") != -1)
            {
               _loc2_ = _loc3_.indexOf(".");
               _loc5_ = _loc3_.substring(0,_loc2_);
               _loc4_.push(_loc5_);
               _loc3_ = _loc3_.substring(_loc2_ + 1);
            }
            _loc8_.addArg(_loc4_);
            _loc8_.addArg(convertLabelToFrameEvent(_loc3_));
            return _loc8_;
         }
         if(param1 == "stop" || param1 == "stop()")
         {
            _loc8_ = new FrameEvent();
            _loc8_.type = "stop";
            return _loc8_;
         }
         if(param1 == "play" || param1 == "play()")
         {
            _loc8_ = new FrameEvent();
            _loc8_.type = "play";
            return _loc8_;
         }
         if(param1.indexOf("gotoAnd") != -1)
         {
            _loc8_ = new FrameEvent();
            _loc2_ = param1.indexOf("(") + 1;
            _loc6_ = param1.indexOf(")");
            _loc7_ = Number(_loc5_ = param1.slice(_loc2_,_loc6_));
            if(!isNaN(_loc7_))
            {
               _loc8_.addArg(_loc7_);
            }
            else
            {
               _loc8_.addArg(_loc5_);
            }
            if(param1.indexOf("gotoAndPlay") != -1)
            {
               _loc8_.type = "gotoAndPlay";
            }
            else
            {
               if(param1.indexOf("gotoAndStop") == -1)
               {
                  trace("Error :: TimelineUtils :: checkForFrameEvent :: " + param1 + " is an invalid method.");
                  return null;
               }
               _loc8_.type = "gotoAndStop";
            }
            return _loc8_;
         }
         return null;
      }
   }
}

