package game.scenes.examples.hitAreas
{
   import ash.core.Node;
   import engine.components.Id;
   import game.components.hit.EntityIdList;
   
   public class LastHitDisplayNode extends Node
   {
      
      public var entityIdList:EntityIdList;
      
      public var id:Id;
      
      public function LastHitDisplayNode()
      {
         super();
      }
   }
}

