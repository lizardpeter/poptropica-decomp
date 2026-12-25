package game.nodes.ui
{
   import ash.core.Node;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.ui.TextDisplay;
   
   public class TextDisplayNode extends Node
   {
      
      public var textDisplay:TextDisplay;
      
      public var spatial:Spatial;
      
      public var display:Display;
      
      public function TextDisplayNode()
      {
         super();
      }
   }
}

