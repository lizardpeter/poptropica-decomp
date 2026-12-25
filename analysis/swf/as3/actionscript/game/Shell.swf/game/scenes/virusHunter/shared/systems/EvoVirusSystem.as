package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import game.components.hit.MovieClipHit;
   import game.scenes.virusHunter.foreArm.nodes.CutNode;
   import game.scenes.virusHunter.shared.components.EvoVirus;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.EvoVirusMotionNode;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.util.GeomUtils;
   
   public class EvoVirusSystem extends ListIteratingSystem
   {
      
      private static const CUT_TORN:String = "squish_06.mp3";
      
      private var _creator:EnemyCreator;
      
      private var _virusNodes:NodeList;
      
      private var _sceneDamageNodes:NodeList;
      
      private var _cutNodes:NodeList;
      
      private var _killCountNodes:NodeList;
      
      public function EvoVirusSystem(creator:EnemyCreator)
      {
         super(EvoVirusMotionNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:EvoVirusMotionNode, time:Number) : void
      {
         var killCountNode:KillCountNode = null;
         var targetDistance:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         var cutNode:CutNode = null;
         var audio:Audio = null;
         var degrees:Number = NaN;
         var delta:Number = NaN;
         if(node.virus.state != "explode")
         {
            if(node.virus.state == "die")
            {
               node.virus.state = "inactive";
               _creator.releaseEntity(node.entity);
               node.entity.remove(EvoVirus);
               node.virus.init = false;
               return;
            }
            if(node.timeline.currentFrameData)
            {
               if(node.timeline.currentFrameData.label == "switchAttackState" || node.timeline.currentFrameData.label == "switchHitState")
               {
                  node.virus.state = "seek";
                  node.damageTarget.isHit = false;
               }
            }
            if(node.damageTarget.isHit && !node.damageTarget.isTriggered)
            {
               if(node.damageTarget.damage > node.damageTarget.maxDamage)
               {
                  killCountNode = _killCountNodes.head;
                  if(killCountNode)
                  {
                     killCountNode.killCount.count["evoVirus"]++;
                  }
                  node.virus.state = "explode";
                  node.entity.remove(MovieClipHit);
                  node.timeline.gotoAndPlay("explode");
                  _creator.createRandomPickup(node.spatial.x,node.spatial.y,false);
               }
               else if(node.virus.state != "hit")
               {
                  node.virus.state = "hit";
                  node.timeline.gotoAndPlay("hit");
               }
            }
            else
            {
               cutNode = _cutNodes.head;
               while(cutNode)
               {
                  if(cutNode.cut.state == "sealed")
                  {
                     targetDistance = GeomUtils.spatialDistance(node.spatial,cutNode.spatial);
                     if(targetDistance < node.virus.aquireDistance && node.virus.state != "attack")
                     {
                        if(targetDistance < node.virus.attackDistance)
                        {
                           node.timeline.gotoAndPlay("attack");
                           node.virus.state = "attack";
                           cutNode.cut.health -= 0.5;
                           audio = cutNode.entity.get(Audio);
                           if(audio == null)
                           {
                              audio = new Audio();
                              cutNode.entity.add(audio);
                           }
                           audio.play("effects/" + "squish_06.mp3",false,"position");
                           node.motion.velocity.x = 0;
                           node.motion.velocity.y = 0;
                        }
                        else
                        {
                           node.virus.state = "locked_on";
                           dx = cutNode.spatial.x - node.spatial.x;
                           dy = cutNode.spatial.y - node.spatial.y;
                           angle = Math.atan2(dy,dx);
                           node.motion.velocity.x = Math.cos(angle) * node.virus.aquireVelocity;
                           node.motion.velocity.y = Math.sin(angle) * node.virus.aquireVelocity;
                           node.spatial.rotation = angle * (180 / 3.141592653589793);
                        }
                     }
                  }
                  cutNode = cutNode.next;
               }
               if(node.virus.state != "locked_on")
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,node.target.target);
                  if(targetDistance < node.virus.aquireDistance)
                  {
                     if(node.virus.state != "attack")
                     {
                        if(targetDistance < node.virus.attackDistance)
                        {
                           node.timeline.gotoAndPlay("attack");
                           node.virus.state = "attack";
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
                  }
               }
               else
               {
                  node.virus.state = "seek";
               }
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
         _cutNodes = systemManager.getNodeList(CutNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(EvoVirusMotionNode);
         systemManager.releaseNodeList(CutNode);
         super.removeFromEngine(systemManager);
      }
   }
}

