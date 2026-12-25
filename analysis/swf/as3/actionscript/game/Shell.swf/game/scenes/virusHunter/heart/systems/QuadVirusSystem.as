package game.scenes.virusHunter.heart.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Audio;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.scenes.virusHunter.heart.components.QuadVirus;
   import game.scenes.virusHunter.heart.nodes.BodyNode;
   import game.scenes.virusHunter.heart.nodes.QuadVirusNode;
   import game.scenes.virusHunter.heart.nodes.RigidArmNode;
   
   public class QuadVirusSystem extends System
   {
      
      private static const MAX_VIRUS_DAMAGE:Number = 30;
      
      private static const VIRUS_SLOW_RADIUS:Number = 300;
      
      private static const VIRUS_HALT_RADIUS:Number = 36;
      
      private var bodyNodes:NodeList;
      
      private var virusNodes:NodeList;
      
      private var armNodes:NodeList;
      
      public function QuadVirusSystem()
      {
         super();
      }
      
      override public function addToEngine(e:Engine) : void
      {
         var node:QuadVirusNode = null;
         bodyNodes = e.getNodeList(BodyNode);
         virusNodes = e.getNodeList(QuadVirusNode);
         armNodes = e.getNodeList(RigidArmNode);
         virusNodes.nodeAdded.add(quadNodeAdded);
         node = virusNodes.head;
         while(node)
         {
            quadNodeAdded(node);
            node = node.next;
         }
         super.addToEngine(e);
      }
      
      override public function update(time:Number) : void
      {
         var virusNode:QuadVirusNode = virusNodes.head;
         if(!virusNode)
         {
            return;
         }
         var virusInfo:QuadVirus = virusNode.virusInfo;
         if(virusInfo.targetMove)
         {
            doTargetMove(virusNode,virusInfo,time);
         }
         else if(!checkBodyDamage(virusNode))
         {
            if(virusInfo.curState != null)
            {
               virusInfo.curState.update(time);
            }
         }
      }
      
      private function checkBodyDamage(virusNode:QuadVirusNode) : Boolean
      {
         var blink:ColorBlink = null;
         var bodyNode:BodyNode = bodyNodes.head;
         var info:QuadVirus = virusNode.virusInfo;
         if(info.hittable)
         {
            if(bodyNode.damageTarget.damage > 30)
            {
               virusNode.motion.acceleration.x = virusNode.motion.acceleration.y = 0;
               virusNode.motion.previousAcceleration.x = virusNode.motion.previousAcceleration.y = 0;
               bodyNode.damageTarget.damage = 0;
               bodyNode.damageTarget.isHit = false;
               bodyNode.hit.isHit = false;
               info.hittable = false;
               info.curState = null;
               blink = virusNode.entity.get(ColorBlink);
               if(blink == null)
               {
                  blink = new ColorBlink(6684672,0.43,info.hitCooldown);
                  virusNode.entity.add(blink,ColorBlink);
                  blink.onComplete = null;
               }
               blink.start();
               if(Boolean(info.onVirusWounded))
               {
                  info.onVirusWounded();
               }
               return true;
            }
            if(bodyNode.damageTarget.isHit == true && bodyNode.hit.isHit)
            {
               virusNode.entity.get(Audio).play("effects/squish_01.mp3");
               bodyNode.damageTarget.isHit = false;
               info.hittable = false;
               blink = virusNode.entity.get(ColorBlink);
               if(blink == null)
               {
                  blink = new ColorBlink(6684672,0.43,info.hitCooldown);
                  virusNode.entity.add(blink,ColorBlink);
                  blink.onComplete = this.virusBlinkDone;
               }
               blink.start();
            }
         }
         return false;
      }
      
      private function virusBlinkDone(e:Entity) : void
      {
         var info:QuadVirus = e.get(QuadVirus);
         info.hittable = true;
         var bodyNode:BodyNode = bodyNodes.head;
         bodyNode.damageTarget.isHit = false;
         bodyNode.hit.isHit = false;
      }
      
      private function doTargetMove(node:QuadVirusNode, virus:QuadVirus, time:Number) : void
      {
         var bodyNode:BodyNode = null;
         var cos:Number = NaN;
         var sin:Number = NaN;
         var dot:Number = NaN;
         var tx:Number = virus.targetX - node.spatial.x;
         var ty:Number = virus.targetY - node.spatial.y;
         var d:Number = Math.sqrt(tx * tx + ty * ty);
         var vel:Point = node.motion.velocity;
         if(d < 300)
         {
            if(d < 36)
            {
               vel.x = vel.y = 0;
               node.motion.acceleration.x = node.motion.acceleration.y = 0;
               node.motion.previousAcceleration.x = node.motion.previousAcceleration.y = 0;
               node.motion.rotationVelocity = 0;
               virus.endTargetMove();
               bodyNode = bodyNodes.head;
               bodyNode.damageTarget.isHit = false;
               bodyNode.hit.isHit = false;
               return;
            }
            turnTowards(node,Math.atan2(ty,tx),time);
            vel.x -= 0.1 * vel.x * time;
            vel.y -= 0.1 * vel.y * time;
            vel.x += (tx - vel.x) * time;
            vel.y += (ty - vel.y) * time;
         }
         else
         {
            turnTowards(node,Math.atan2(ty,tx),time);
            cos = Math.cos(node.spatial.rotation * 3.141592653589793 / 180);
            sin = Math.sin(node.spatial.rotation * 3.141592653589793 / 180);
            dot = tx * cos + ty * sin;
            if(dot > 0)
            {
               vel.x += (600 * cos - vel.x) * 0.5 * time;
               vel.y += (600 * sin - vel.y) * 0.5 * time;
            }
            else
            {
               vel.x -= vel.x * time;
               vel.y -= vel.y * time;
            }
         }
      }
      
      private function turnTowards(node:QuadVirusNode, theta:Number, time:Number) : void
      {
         var dtheta:Number = theta - node.spatial.rotation * 3.141592653589793 / 180;
         if(dtheta > 3.141592653589793)
         {
            dtheta -= 2 * 3.141592653589793;
         }
         else if(dtheta < -3.141592653589793)
         {
            dtheta += 2 * 3.141592653589793;
         }
         if(Math.abs(dtheta) < 0.01)
         {
            node.motion.rotationVelocity = 0;
            node.spatial.rotation = theta * 180 / 3.141592653589793;
         }
         else if(Math.abs(dtheta) < 0.2)
         {
            node.motion.rotationVelocity += dtheta * 180 / 3.141592653589793 / 0.5 - node.motion.rotationVelocity;
         }
         else
         {
            if(dtheta < 0)
            {
               node.motion.rotationVelocity -= 160 * time;
            }
            else
            {
               node.motion.rotationVelocity += 160 * time;
            }
            if(node.motion.rotationVelocity > 160)
            {
               node.motion.rotationVelocity = 160;
            }
            else if(node.motion.rotationVelocity < -160)
            {
               node.motion.rotationVelocity = -160;
            }
         }
      }
      
      private function removeEntity(v:Vector.<Entity>, e:Entity) : void
      {
         var i:int = 0;
         for(i = v.length - 1; i >= 0; )
         {
            if(v[i] == e)
            {
               v[i] = v[v.length - 1];
               v.pop();
               return;
            }
            i--;
         }
      }
      
      private function removeIndex(v:Vector.<Entity>, i:int) : void
      {
         v[i] = v[v.length - 1];
         v.pop();
      }
      
      private function quadNodeAdded(node:QuadVirusNode) : void
      {
         var virus:QuadVirus = node.virusInfo;
         virus.entity = node.entity;
         virus.clip = node.display.displayObject as MovieClip;
         virus.armEntities = node.children.children;
         virus.entity.add(new Audio());
         virus.init();
      }
      
      override public function removeFromEngine(e:Engine) : void
      {
         super.removeFromEngine(e);
         virusNodes.nodeAdded.remove(quadNodeAdded);
         bodyNodes = null;
         virusNodes = null;
         armNodes = null;
      }
   }
}

