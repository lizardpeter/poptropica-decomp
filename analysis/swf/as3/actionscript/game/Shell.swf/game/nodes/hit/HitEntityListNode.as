package game.nodes.hit
{
   import ash.core.Node;
   import engine.components.Id;
   import game.components.hit.EntityIdList;
   
   public class HitEntityListNode extends Node
   {
      
      public var hits:EntityIdList;
      
      public var id:Id;
      
      public var optional:Array = [Id];
      
      public function HitEntityListNode()
      {
         super();
      }
   }
}

