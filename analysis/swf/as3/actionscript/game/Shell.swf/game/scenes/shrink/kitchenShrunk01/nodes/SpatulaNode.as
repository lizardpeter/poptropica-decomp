package game.scenes.shrink.kitchenShrunk01.nodes
{
   import ash.core.Node;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.scenes.shrink.kitchenShrunk01.components.Spatula;
   
   public class SpatulaNode extends Node
   {
      
      public var spatula:Spatula;
      
      public var spatial:Spatial;
      
      public var motion:Motion;
      
      public function SpatulaNode()
      {
         super();
      }
   }
}

