package game.systems.timeline
{
   import game.components.timeline.Timeline;
   import game.data.animation.FrameEvent;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.timeline.TimelineRigNode;
   import game.systems.GameSystem;
   import game.util.SkinUtils;
   
   public class TimelineRigSystem extends GameSystem
   {
      
      public static const FRAME_EVENT_SET_EYES:String = "setEyes";
      
      public static const FRAME_EVENT_SET_PART:String = "setPart";
      
      public function TimelineRigSystem()
      {
         super(TimelineRigNode,updateNode);
         super._defaultPriority = 5;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
         super.onlyApplyLastUpdateOnCatchup = true;
      }
      
      private function updateNode(param1:TimelineRigNode, param2:Number) : void
      {
         if(!param1.timeline.lock)
         {
            if(param1.timeline.currentFrameData != null)
            {
               if(param1.timeline.labels.length > 0)
               {
                  handleLabels(param1);
               }
               if(param1.timeline.events.length > 0)
               {
                  handleFrameEvents(param1);
               }
            }
         }
      }
      
      private function handleLabels(param1:TimelineRigNode) : void
      {
         var _loc3_:String = null;
         var _loc2_:Timeline = param1.timeline;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_.labels.length)
         {
            _loc3_ = String(_loc2_.labels[_loc4_]);
            param1.rigAnim.current.reachedFrameLabel(param1.parent.parent,_loc3_);
            _loc4_++;
         }
      }
      
      private function handleFrameEvents(param1:TimelineRigNode) : void
      {
         var _loc2_:Timeline = param1.timeline;
         var _loc3_:uint = 0;
         _loc3_;
         while(_loc3_ < _loc2_.events.length)
         {
            if(handleFrameEvent(_loc2_.events[_loc3_],param1))
            {
               _loc2_.events.splice(_loc3_,1);
               _loc3_--;
            }
            _loc3_++;
         }
      }
      
      private function handleFrameEvent(param1:FrameEvent, param2:TimelineRigNode) : Boolean
      {
         switch(param1.type)
         {
            case "setPart":
               return SkinUtils.setSkinPart(param2.parent.parent,param1.args[0],param1.args[1],false);
            case "setEyes":
               if(param1.args.length == 2)
               {
                  return SkinUtils.setEyeStates(param2.parent.parent,param1.args[0],param1.args[1],false);
               }
               return SkinUtils.setEyeStates(param2.parent.parent,param1.args[0],null,false);
            default:
               return false;
         }
      }
   }
}

