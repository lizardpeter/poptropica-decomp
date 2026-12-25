package game.scenes.virusHunter.heart.systems
{
   import flash.display.MovieClip;
   import game.components.hit.MovieClipHit;
   import game.scenes.virusHunter.heart.nodes.FatDamageNode;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.systems.GameSystem;
   import game.util.TimelineUtils;
   
   public class FatDamageSystem extends GameSystem
   {
      
      public function FatDamageSystem()
      {
         super(FatDamageNode,updateNode,null,null);
      }
      
      private function updateNode(node:FatDamageNode, time:Number) : void
      {
         if(node.damage.damage > 0)
         {
            killFat(node);
         }
      }
      
      private function killFat(node:FatDamageNode) : void
      {
         var anim:MovieClip = node.swapDisplay.saveClip as MovieClip;
         node.swapDisplay.swap();
         TimelineUtils.convertClip(anim,this.group,node.entity);
         node.entity.remove(DamageTarget);
         node.entity.remove(MovieClipHit);
      }
   }
}

