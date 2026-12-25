package game.nodes.entity
{
   import ash.core.Node;
   import engine.components.Display;
   import game.components.entity.Parent;
   import game.components.entity.character.Rig;
   import game.components.entity.character.part.PartLayer;
   
   public class PartLayerNode extends Node
   {
      
      public var partLayer:PartLayer;
      
      public var rig:Rig;
      
      public var display:Display;
      
      public var parent:Parent;
      
      public function PartLayerNode()
      {
         super();
      }
   }
}

