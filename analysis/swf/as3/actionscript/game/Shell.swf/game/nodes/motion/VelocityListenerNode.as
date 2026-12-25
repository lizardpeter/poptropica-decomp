package game.nodes.motion
{
   import ash.core.Node;
   import engine.components.Motion;
   import game.components.motion.VelocityListener;
   
   public class VelocityListenerNode extends Node
   {
      
      public var velocityListener:VelocityListener;
      
      public var motion:Motion;
      
      public function VelocityListenerNode()
      {
         super();
      }
   }
}

