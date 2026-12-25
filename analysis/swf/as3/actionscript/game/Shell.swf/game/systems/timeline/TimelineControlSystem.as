package game.systems.timeline
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.components.timeline.Timeline;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.timeline.TimelineNode;
   import game.util.EntityUtils;
   
   public class TimelineControlSystem extends System
   {
      
      protected var _nodes:NodeList;
      
      protected var _game:Engine;
      
      protected var _timelineManager:TimelineManager;
      
      public function TimelineControlSystem()
      {
         super();
         super._defaultPriority = 4;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(TimelineNode);
         _game = param1;
         _timelineManager = new TimelineManager();
         _nodes.nodeRemoved.add(nodeRemoved);
      }
      
      private function nodeRemoved(param1:TimelineNode) : void
      {
         param1.timeline.labelHandlers = null;
         param1.timeline.labelReached.removeAll();
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:TimelineNode = null;
         var _loc3_:Timeline = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            if(!EntityUtils.sleeping(_loc2_.entity))
            {
               _loc3_ = _loc2_.timeline;
               _loc3_.labels.length = 0;
               _loc3_.frameAdvance = true;
               _timelineManager.updateTimeline(_loc3_,_loc2_.entity);
               _timelineManager.handleLabels(_loc3_);
            }
            _loc2_ = _loc2_.next;
         }
      }
   }
}

