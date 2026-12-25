package game.scenes.virusHunter.heart.systems
{
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import flash.display.DisplayObjectContainer;
   import game.components.hit.Radial;
   import game.scenes.virusHunter.heart.nodes.NerveNode;
   import game.systems.GameSystem;
   
   public class NerveHitSystem extends GameSystem
   {
      
      private var hits:DisplayObjectContainer;
      
      public function NerveHitSystem(hits:DisplayObjectContainer)
      {
         super(NerveNode,updateNode,null,null);
         this.hits = hits;
      }
      
      private function updateNode(node:NerveNode, time:Number) : void
      {
         var id:int = 0;
         if(node.damageTarget.damage > 0)
         {
            id = node.nerve.id;
            TweenLite.to(hits["muscle" + 2 * id],2,{
               "scaleX":1,
               "scaleY":1
            });
            TweenLite.to(hits["muscle" + (2 * id - 1)],2,{
               "scaleX":1,
               "scaleY":1,
               "onComplete":nerveDone,
               "onCompleteParams":[id]
            });
            node.entity.remove(Radial);
            super.group.removeEntity(node.entity);
         }
      }
      
      private function nerveDone(id:int) : void
      {
         var wall:Entity = super.group.getEntityById("virusBlock" + id);
         wall.remove(Radial);
         super.group.removeEntity(wall);
      }
   }
}

