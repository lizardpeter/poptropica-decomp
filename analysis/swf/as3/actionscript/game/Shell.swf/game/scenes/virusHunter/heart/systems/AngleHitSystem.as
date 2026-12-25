package game.scenes.virusHunter.heart.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.SceneCollisionNode;
   import game.scenes.virusHunter.heart.components.AngleHit;
   import game.scenes.virusHunter.heart.nodes.AngleHitNode;
   import game.util.EntityUtils;
   
   public class AngleHitSystem extends System
   {
      
      private var hitPoint:Point = new Point(0,0);
      
      private var _hits:NodeList;
      
      private var _colliders:NodeList;
      
      public function AngleHitSystem()
      {
         super();
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
         _colliders = systemManager.getNodeList(SceneCollisionNode);
         _hits = systemManager.getNodeList(AngleHitNode);
         _hits.nodeAdded.add(this.hitAdded);
      }
      
      override public function update(time:Number) : void
      {
         var node:SceneCollisionNode = null;
         node = _colliders.head;
         while(node)
         {
            if(!EntityUtils.sleeping(node.entity))
            {
               updateNode(node,time);
            }
            node = node.next;
         }
      }
      
      private function updateNode(node:SceneCollisionNode, time:Number) : void
      {
         var hitNode:AngleHitNode = null;
         var angleHit:AngleHit = null;
         var dy:Number = NaN;
         var dx:Number = NaN;
         var cross:Number = NaN;
         var dot:Number = NaN;
         var hitDisplay:Display = null;
         var motion:Motion = node.motion;
         hitNode = _hits.head;
         while(hitNode)
         {
            if(!hitNode.sleep.sleeping)
            {
               angleHit = hitNode.angleHit;
               if(angleHit.enabled != false)
               {
                  hitDisplay = hitNode.entity.get(Display);
                  if(hitDisplay != null)
                  {
                     if(hitDisplay.displayObject.parent != node.display.displayObject.parent)
                     {
                        hitPoint.setTo(0,0);
                        hitPoint = hitDisplay.displayObject.localToGlobal(hitPoint);
                        hitPoint = node.display.displayObject.parent.globalToLocal(hitPoint);
                        dx = motion.x - hitPoint.x;
                        dy = motion.y - hitPoint.y;
                     }
                     else
                     {
                        dx = motion.x - hitNode.spatial.x;
                        dy = motion.y - hitNode.spatial.y;
                     }
                  }
                  else
                  {
                     dx = motion.x - hitNode.spatial.x;
                     dy = motion.y - hitNode.spatial.y;
                  }
                  dot = dx * angleHit.cos + dy * angleHit.sin;
                  if(Math.abs(dot) <= angleHit.height)
                  {
                     cross = dx * angleHit.sin - dy * angleHit.cos;
                     if(Math.abs(cross) <= angleHit.thickness)
                     {
                        dot = motion.velocity.x * angleHit.sin - motion.velocity.y * angleHit.cos;
                        if(!(cross > 0 && dot > 0 || cross < 0 && dot < 0))
                        {
                           if(cross > 0)
                           {
                              motion.x += angleHit.sin * (angleHit.thickness - cross);
                              motion.y -= angleHit.cos * (angleHit.thickness - cross);
                           }
                           else
                           {
                              motion.x += angleHit.sin * (-angleHit.thickness - cross);
                              motion.y -= angleHit.cos * (-angleHit.thickness - cross);
                           }
                           dot *= 1 + angleHit.rebound;
                           motion.velocity.x -= dot * angleHit.sin;
                           motion.velocity.y += dot * angleHit.cos;
                        }
                     }
                  }
               }
            }
            hitNode = hitNode.next;
         }
      }
      
      public function hitAdded(node:AngleHitNode) : void
      {
         var spatial:Spatial = null;
         var angleHit:AngleHit = node.angleHit;
         if(angleHit.useSpatialAngle)
         {
            spatial = node.spatial;
            angleHit.cos = Math.cos(spatial.rotation * 3.141592653589793 / 180);
            angleHit.sin = Math.sin(spatial.rotation * 3.141592653589793 / 180);
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         _hits.nodeAdded.remove(hitAdded);
         systemManager.releaseNodeList(SceneCollisionNode);
         systemManager.releaseNodeList(AngleHitNode);
         _hits = null;
         super.removeFromEngine(systemManager);
      }
   }
}

