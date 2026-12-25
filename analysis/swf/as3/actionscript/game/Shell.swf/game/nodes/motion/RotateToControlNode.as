package game.nodes.motion
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.components.motion.RotateControl;
   import game.components.motion.TargetSpatial;
   
   public class RotateToControlNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var target:TargetSpatial;
      
      public var rotateControl:RotateControl;
      
      public function RotateToControlNode()
      {
         super();
      }
   }
}

