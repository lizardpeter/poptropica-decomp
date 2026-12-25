package game.nodes.hit
{
   import ash.core.Node;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.hit.Ceiling;
   
   public class CeilingHitNode extends Node
   {
      
      public var spatial:Spatial;
      
      public var display:Display;
      
      public var hit:Ceiling;
      
      public function CeilingHitNode()
      {
         super();
      }
   }
}

