package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.util.Command;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.hit.MovieClipHit;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.shared.components.WhiteBloodCell;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.BacteriaMotionNode;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.scenes.virusHunter.shared.nodes.WhiteBloodCellMotionNode;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.TimelineUtils;
   
   public class WhiteBloodCellSystem extends ListIteratingSystem
   {
      
      private var _creator:EnemyCreator;
      
      private var _killCountNodes:NodeList;
      
      private var _bacteria:NodeList;
      
      public function WhiteBloodCellSystem(creator:EnemyCreator)
      {
         super(WhiteBloodCellMotionNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:WhiteBloodCellMotionNode, time:Number) : void
      {
         var bacteriaNode:BacteriaMotionNode = null;
         var timeline:Timeline = null;
         var killCountNode:KillCountNode = null;
         var targetDistance:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         if(EntityUtils.sleeping(node.entity))
         {
            node.entity.remove(WhiteBloodCell);
            _creator.releaseEntity(node.entity);
            return;
         }
         if(!node.whiteBloodCell.init)
         {
            initWhiteBloodCell(node);
         }
         else
         {
            if(node.whiteBloodCell.state == "die")
            {
               node.entity.remove(WhiteBloodCell);
               _creator.releaseEntity(node.entity);
               return;
            }
            if(node.whiteBloodCell.state != "explode")
            {
               timeline = node.entity.get(Timeline);
               if(node.damageTarget.damage > node.damageTarget.maxDamage)
               {
                  killCountNode = _killCountNodes.head;
                  if(killCountNode)
                  {
                     killCountNode.killCount.count["whiteBloodCell"]++;
                  }
                  node.whiteBloodCell.state = "explode";
                  node.entity.remove(MovieClipHit);
                  timeline.gotoAndPlay("explode");
               }
               else if(node.whiteBloodCell.state != "attack")
               {
                  targetDistance = GeomUtils.spatialDistance(node.spatial,node.target.target);
                  if(node.whiteBloodCell.alwaysAquire || targetDistance < node.whiteBloodCell.aquireDistance || node.damageTarget.damage > 0)
                  {
                     if(targetDistance < node.whiteBloodCell.attackDistance && node.whiteBloodCell.state != "exit")
                     {
                        node.whiteBloodCell.state = "attack";
                        timeline.gotoAndPlay("attack");
                     }
                     else
                     {
                        if(node.whiteBloodCell.state != "exit")
                        {
                           node.whiteBloodCell.state = "aquire";
                        }
                        dx = node.target.target.x - node.spatial.x;
                        dy = node.target.target.y - node.spatial.y;
                        updateAngle(node,Math.atan2(dy,dx));
                     }
                  }
                  bacteriaNode = _bacteria.head;
                  while(bacteriaNode)
                  {
                     if(bacteriaNode.bacteria.state == "seek")
                     {
                        targetDistance = GeomUtils.spatialDistance(node.spatial,bacteriaNode.spatial);
                        if(node.whiteBloodCell.alwaysAquire || targetDistance < node.whiteBloodCell.aquireDistance)
                        {
                           if(targetDistance < node.whiteBloodCell.attackDistance)
                           {
                              node.whiteBloodCell.state = "attack";
                              timeline.gotoAndPlay("attack");
                              bacteriaNode.damageTarget.damage += 0.2;
                              node.motion.velocity.x = 0;
                              node.motion.velocity.y = 0;
                           }
                           else
                           {
                              node.whiteBloodCell.state = "aquire";
                              dx = bacteriaNode.spatial.x - node.spatial.x;
                              dy = bacteriaNode.spatial.y - node.spatial.y;
                              updateAngle(node,Math.atan2(dy,dx));
                           }
                        }
                     }
                     bacteriaNode = bacteriaNode.next;
                  }
               }
            }
         }
      }
      
      private function updateAngle(node:WhiteBloodCellMotionNode, angle:Number) : void
      {
         node.motion.velocity.x = Math.cos(angle) * node.whiteBloodCell.aquireVelocity;
         node.motion.velocity.y = Math.sin(angle) * node.whiteBloodCell.aquireVelocity;
         var degrees:Number = angle * (180 / 3.141592653589793);
         var delta:Number = node.spatial.rotation - degrees;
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
      
      private function initWhiteBloodCell(node:WhiteBloodCellMotionNode) : void
      {
         var timeline:Timeline = null;
         var sleep:Sleep = null;
         var clip:MovieClip = MovieClip(EntityUtils.getDisplayObject(node.entity));
         if(clip)
         {
            sleep = node.entity.get(Sleep);
            sleep.ignoreOffscreenSleep = true;
            sleep.useEdgeForBounds = false;
            TimelineUtils.convertClip(clip.content,EntityUtils.getOwningGroup(node.entity),node.entity);
            timeline = node.entity.get(Timeline);
            timeline.labelReached.add(Command.create(labelHandeler,node));
            node.whiteBloodCell.state = "aquire";
            node.whiteBloodCell.init = true;
         }
      }
      
      private function labelHandeler(label:String, node:WhiteBloodCellMotionNode) : void
      {
         var timeline:Timeline = null;
         if(node.entity)
         {
            timeline = node.entity.get(Timeline);
            if(timeline)
            {
               switch(label)
               {
                  case "endSwimloop":
                     timeline.gotoAndPlay("swimloop");
                     break;
                  case "endReturnToIdle":
                     timeline.gotoAndPlay("idle");
                     break;
                  case "endAttack":
                     timeline.gotoAndPlay("returnToIdle");
                     if(node.whiteBloodCell.state != "exit")
                     {
                        node.whiteBloodCell.state = "idle";
                     }
                     break;
                  case "endSwimStart":
                     timeline.gotoAndPlay("swimloop");
                     break;
                  case "endIdle":
                     timeline.gotoAndPlay("swimStart");
                     break;
                  case "endExplode":
                     timeline.paused = true;
                     node.whiteBloodCell.state = "die";
               }
            }
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _killCountNodes = systemManager.getNodeList(KillCountNode);
         _bacteria = systemManager.getNodeList(BacteriaMotionNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(WhiteBloodCellMotionNode);
         systemManager.releaseNodeList(BacteriaMotionNode);
         super.removeFromEngine(systemManager);
      }
   }
}

