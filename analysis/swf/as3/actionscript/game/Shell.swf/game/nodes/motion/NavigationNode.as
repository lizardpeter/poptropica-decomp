package game.nodes.motion
{
   import ash.core.Node;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   
   public class NavigationNode extends Node
   {
      
      public var navigation:Navigation;
      
      public var spatial:Spatial;
      
      public var motionControl:MotionControl;
      
      public var motionTarget:MotionTarget;
      
      public var motion:Motion;
      
      public function NavigationNode()
      {
         super();
      }
   }
}

