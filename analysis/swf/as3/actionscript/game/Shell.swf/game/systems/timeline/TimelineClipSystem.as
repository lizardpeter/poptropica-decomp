package game.systems.timeline
{
   import ash.tools.ListIteratingSystem;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.timeline.TimelineClipNode;
   
   public class TimelineClipSystem extends ListIteratingSystem
   {
      
      public function TimelineClipSystem()
      {
         super(TimelineClipNode,updateNode);
         super._defaultPriority = 5;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      private function nodeRemoved(param1:TimelineClipNode) : void
      {
         param1.timelineClip.mc.stop();
         param1.timelineClip.mc = null;
      }
      
      private function updateNode(param1:TimelineClipNode, param2:Number) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:Timeline = param1.timeline;
         if(!_loc4_.lock)
         {
            if(_loc4_.currentIndex != -1)
            {
               _loc3_ = param1.timelineClip.mc;
               if(_loc4_.currentIndex != _loc3_.currentFrame - 1)
               {
                  _loc3_.gotoAndStop(_loc4_.currentIndex + 1);
               }
            }
         }
      }
   }
}

