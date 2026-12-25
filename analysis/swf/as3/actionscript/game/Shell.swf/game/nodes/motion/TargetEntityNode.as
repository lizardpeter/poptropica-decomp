package game.nodes.motion
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.components.motion.MotionTarget;
   import game.components.motion.TargetEntity;
   
   public class TargetEntityNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var targetEntity:TargetEntity;
      
      public var motionTarget:MotionTarget;
      
      public function TargetEntityNode()
      {
         super();
      }
   }
}

