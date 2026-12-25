package game.nodes.scene
{
   import ash.core.Node;
   import engine.components.Motion;
   import game.components.entity.Dialog;
   import game.components.entity.character.Player;
   
   public class SceneDialogNode extends Node
   {
      
      public var dialog:Dialog;
      
      public var player:Player;
      
      public var motion:Motion;
      
      public function SceneDialogNode()
      {
         super();
      }
   }
}

