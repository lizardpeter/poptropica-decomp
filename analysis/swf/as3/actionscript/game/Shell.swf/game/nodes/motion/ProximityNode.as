package game.nodes.motion
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.components.motion.Proximity;
   
   public class ProximityNode extends Node
   {
      
      public var currentLoc:Spatial;
      
      public var proximity:Proximity;
      
      public function ProximityNode()
      {
         super();
      }
   }
}

