package game.nodes.timeline
{
   import ash.core.Node;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.BitmapTimeline;
   import game.components.timeline.Timeline;
   
   public class BitmapSequenceNode extends Node
   {
      
      public var timeline:Timeline;
      
      public var sequence:BitmapSequence;
      
      public var bitmapTimeline:BitmapTimeline;
      
      public function BitmapSequenceNode()
      {
         super();
      }
   }
}

