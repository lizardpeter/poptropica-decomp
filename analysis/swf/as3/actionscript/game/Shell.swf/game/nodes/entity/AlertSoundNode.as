package game.nodes.entity
{
   import ash.core.Node;
   import game.components.entity.AlertSound;
   import game.components.hit.EntityIdList;
   
   public class AlertSoundNode extends Node
   {
      
      public var alert:AlertSound;
      
      public var entityList:EntityIdList;
      
      public function AlertSoundNode()
      {
         super();
      }
   }
}

