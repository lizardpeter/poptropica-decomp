package game.nodes
{
   import ash.core.Node;
   import engine.components.Spatial;
   import game.components.Emitter;
   
   public class ParticleNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var emitter:Emitter;
      
      public function ParticleNode()
      {
         super();
      }
   }
}

