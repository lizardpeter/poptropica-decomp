package game.scenes.lands.shared.nodes
{
   import ash.core.Node;
   import game.scenes.lands.shared.components.FocusTileComponent;
   import game.scenes.lands.shared.components.LandEditContext;
   import game.scenes.lands.shared.components.LandInteraction;
   
   public class LandInteractionNode extends Node
   {
      
      public var interaction:LandInteraction;
      
      public var tileFocus:FocusTileComponent;
      
      public var editContext:LandEditContext;
      
      public function LandInteractionNode()
      {
         super();
      }
   }
}

