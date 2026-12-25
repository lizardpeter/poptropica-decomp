package game.scenes.carrot.computer.nodes
{
   import ash.core.Node;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.scenes.carrot.computer.components.Asteroid;
   
   public class AsteroidNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var motion:Motion;
      
      public var display:Display;
      
      public var asteroid:Asteroid;
      
      public function AsteroidNode()
      {
         super();
      }
   }
}

