package game.scenes.shrink.livingRoomShrunk.StaticSystem
{
   import game.systems.GameSystem;
   
   public class StaticClimbSystem extends GameSystem
   {
      
      public function StaticClimbSystem()
      {
         super(StaticClimbNode,updateNode);
      }
      
      public function updateNode(node:StaticClimbNode, time:Number) : void
      {
         var static:Static = null;
         if(node.climb.isHit)
         {
            static = node.hit.hit.get(Static);
            if(static != null)
            {
               node.static.contactStaticObject(static);
            }
         }
      }
   }
}

