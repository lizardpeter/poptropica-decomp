package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import game.components.hit.MovieClipHit;
   import game.scenes.virusHunter.shared.components.Virus;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.scenes.virusHunter.shared.nodes.VirusMotionNode;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   
   public class VirusSystem extends ListIteratingSystem
   {
      
      private var _creator:EnemyCreator;
      
      private var _killCountNodes:NodeList;
      
      public function VirusSystem(creator:EnemyCreator)
      {
         super(VirusMotionNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:VirusMotionNode, time:Number) : void
      {
         var killCountNode:KillCountNode = null;
         var targetDistance:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         var degrees:Number = NaN;
         var delta:Number = NaN;
         if(EntityUtils.sleeping(node.entity))
         {
            node.virus.state = "inactive";
            node.entity.remove(Virus);
            node.entity.remove(MovieClipHit);
            _creator.releaseEntity(node.entity,false);
            return;
         }
         if(node.virus.state != "explode")
         {
            if(node.virus.state == "die")
            {
               node.virus.state = "inactive";
               _creator.releaseEntity(node.entity,false);
               return;
            }
            if(node.damageTarget.damage >= node.damageTarget.maxDamage)
            {
               killCountNode = _killCountNodes.head;
               if(killCountNode)
               {
                  killCountNode.killCount.count["virus"]++;
               }
               node.virus.state = "explode";
               node.entity.remove(MovieClipHit);
               node.timeline.gotoAndPlay("explode");
               _creator.createRandomPickup(node.spatial.x,node.spatial.y,false);
               return;
            }
            targetDistance = GeomUtils.spatialDistance(node.spatial,node.target.target);
            if(node.virus.alwaysAquire || targetDistance < node.virus.aquireDistance || node.damageTarget.damage > 0)
            {
               if(targetDistance < node.virus.attackDistance)
               {
                  if(node.virus.state != "attack")
                  {
                     node.virus.state = "attack";
                     node.timeline.gotoAndPlay("attack");
                  }
               }
               else
               {
                  node.virus.state = "aquire";
                  dx = node.target.target.x - node.spatial.x;
                  dy = node.target.target.y - node.spatial.y;
                  angle = Math.atan2(dy,dx);
                  node.motion.velocity.x = Math.cos(angle) * node.virus.aquireVelocity;
                  node.motion.velocity.y = Math.sin(angle) * node.virus.aquireVelocity;
                  degrees = angle * (180 / 3.141592653589793);
                  delta = node.spatial.rotation - degrees;
                  if(delta < -180)
                  {
                     node.spatial.rotation += 360;
                     delta += 360;
                  }
                  else if(delta >= 180)
                  {
                     node.spatial.rotation -= 360;
                     delta -= 360;
                  }
                  if(Math.abs(delta) < 0.2)
                  {
                     node.spatial.rotation = degrees;
                  }
                  else
                  {
                     node.spatial.rotation -= delta * 0.1;
                  }
               }
            }
            else
            {
               node.virus.state = "seek";
            }
         }
         else
         {
            if(node.timeline.currentFrameData.label == "endExplode")
            {
               node.spatial.x = -1000;
               node.spatial.y = -1000;
            }
            if(node.timeline.currentFrameData.label == "endVirus")
            {
               node.timeline.stop();
               node.virus.state = "die";
            }
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _killCountNodes = systemManager.getNodeList(KillCountNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(VirusMotionNode);
         super.removeFromEngine(systemManager);
      }
   }
}

