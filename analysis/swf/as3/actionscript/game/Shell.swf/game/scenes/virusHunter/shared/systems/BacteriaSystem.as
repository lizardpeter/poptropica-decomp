package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.components.hit.MovieClipHit;
   import game.scenes.virusHunter.shared.components.Bacteria;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.BacteriaMotionNode;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.systems.GameSystem;
   
   public class BacteriaSystem extends GameSystem
   {
      
      private var _creator:EnemyCreator;
      
      private var _killCountNodes:NodeList;
      
      public function BacteriaSystem(creator:EnemyCreator)
      {
         super(BacteriaMotionNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:BacteriaMotionNode, time:Number) : void
      {
         var killCountNode:KillCountNode = null;
         if(node.bacteria.state != "explode")
         {
            if(node.bacteria.state == "seek")
            {
               node.display.visible = true;
            }
            else if(node.bacteria.state == "die")
            {
               node.bacteria.state = "inactive";
               node.entity.remove(Bacteria);
               _creator.releaseEntity(node.entity);
               return;
            }
            if(node.damageTarget.damage > node.damageTarget.maxDamage)
            {
               killCountNode = _killCountNodes.head;
               killCountNode.killCount.count["bacteria"]++;
               node.bacteria.state = "explode";
               node.entity.remove(MovieClipHit);
               node.timeline.gotoAndPlay("explode");
               return;
            }
         }
         else if(node.timeline.currentFrameData.label == "endExplode")
         {
            node.timeline.stop();
            node.display.visible = false;
            node.bacteria.state = "die";
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _killCountNodes = systemManager.getNodeList(KillCountNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(BacteriaMotionNode);
         super.removeFromEngine(systemManager);
      }
   }
}

