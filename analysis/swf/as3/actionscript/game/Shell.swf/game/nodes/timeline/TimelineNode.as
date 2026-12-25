package game.nodes.timeline
{
   import ash.core.Node;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMaster;
   
   public class TimelineNode extends Node
   {
      
      public var timeline:Timeline;
      
      public var master:TimelineMaster;
      
      public function TimelineNode()
      {
         super();
      }
   }
}

