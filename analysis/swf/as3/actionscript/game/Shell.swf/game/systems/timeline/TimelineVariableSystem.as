package game.systems.timeline
{
   import ash.core.Engine;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMasterVariable;
   import game.nodes.timeline.TimelineVariableNode;
   import game.systems.GameSystem;
   
   public class TimelineVariableSystem extends GameSystem
   {
      
      private var _timelineManager:TimelineManager;
      
      public function TimelineVariableSystem()
      {
         super(TimelineVariableNode,updateNode,null,nodeRemoved);
         super._defaultPriority = 4;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _timelineManager = new TimelineManager();
         super.addToEngine(param1);
      }
      
      private function nodeRemoved(param1:TimelineVariableNode) : void
      {
         param1.timeline.labelHandlers = null;
         param1.timeline.labelReached.removeAll();
      }
      
      private function updateNode(param1:TimelineVariableNode, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc6_:uint = 0;
         var _loc5_:Timeline = param1.timeline;
         var _loc4_:TimelineMasterVariable = param1.masterVariable;
         _loc4_.timeAccumulator = _loc4_.timeAccumulator + param2;
         if(_loc4_.timeAccumulator >= _loc4_.timePerFrame)
         {
            _loc3_ = Math.floor(_loc4_.timeAccumulator / _loc4_.timePerFrame);
            _loc4_.timeAccumulator = _loc4_.precise ? _loc4_.timeAccumulator % _loc4_.timePerFrame : 0;
            _loc5_.labels.length = 0;
            _loc5_.frameAdvance = true;
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               _timelineManager.updateTimeline(_loc5_,param1.entity);
               _loc6_++;
            }
            _timelineManager.handleLabels(_loc5_);
         }
         else
         {
            _loc5_.frameAdvance = false;
         }
      }
   }
}

