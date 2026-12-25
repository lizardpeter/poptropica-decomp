package game.scenes.lands.shared.nodes
{
   import ash.core.Node;
   import game.scenes.lands.shared.components.LandGameComponent;
   import game.scenes.lands.shared.components.TimedTileList;
   
   public class SpecialTilesNode extends Node
   {
      
      public var timers:TimedTileList;
      
      public var gameData:LandGameComponent;
      
      public function SpecialTilesNode()
      {
         super();
      }
   }
}

