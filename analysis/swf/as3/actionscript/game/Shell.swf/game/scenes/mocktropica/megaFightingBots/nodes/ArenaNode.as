package game.scenes.mocktropica.megaFightingBots.nodes
{
   import ash.core.Node;
   import game.scenes.mocktropica.megaFightingBots.components.Arena;
   import game.scenes.mocktropica.megaFightingBots.components.ArenaControl;
   
   public class ArenaNode extends Node
   {
      
      public var arena:Arena;
      
      public var control:ArenaControl;
      
      public function ArenaNode()
      {
         super();
      }
   }
}

