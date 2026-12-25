package engine.nodes
{
   import ash.core.Node;
   import engine.components.Motion;
   import engine.components.Spatial;
   
   public class MotionNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var motion:Motion;
      
      public function MotionNode()
      {
         super();
      }
   }
}

