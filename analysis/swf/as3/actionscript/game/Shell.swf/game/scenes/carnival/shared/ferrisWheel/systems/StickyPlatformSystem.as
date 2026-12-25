package game.scenes.carnival.shared.ferrisWheel.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.nodes.entity.collider.PlatformCollisionNode;
   import game.scenes.carnival.shared.ferrisWheel.components.StickyPlatform;
   import game.scenes.carnival.shared.ferrisWheel.nodes.StickyPlatformNode;
   import game.util.EntityUtils;
   
   public class StickyPlatformSystem extends System
   {
      
      private var nodeList:NodeList;
      
      private var colliders:NodeList;
      
      public function StickyPlatformSystem()
      {
         super();
         super._defaultPriority = 15;
      }
      
      override public function update(time:Number) : void
      {
         var spatial:Spatial = null;
         var sticky:StickyPlatform = null;
         var node:StickyPlatformNode = null;
         var collider:PlatformCollisionNode = null;
         node = this.nodeList.head;
         while(node)
         {
            if(!EntityUtils.sleeping(node.entity))
            {
               sticky = node.sticky;
               spatial = node.spatial;
               collider = this.colliders.head;
               while(collider)
               {
                  if(collider.currentHit.hit == node.entity)
                  {
                     sticky._velocity.setTo(sticky.motionFactorX * (spatial.x - sticky.prevX) / time,sticky.motionFactorY * (spatial.y - sticky.prevY) / time);
                     collider.motion.parentVelocity = sticky._velocity;
                  }
                  collider = collider.next;
               }
               sticky.prevX = spatial.x;
               sticky.prevY = spatial.y;
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:StickyPlatformNode = null;
         this.nodeList = systemManager.getNodeList(StickyPlatformNode);
         node = this.nodeList.head;
         while(node)
         {
            this.nodeAdded(node);
            node = node.next;
         }
         this.nodeList.nodeAdded.add(this.nodeAdded);
         this.colliders = systemManager.getNodeList(PlatformCollisionNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(StickyPlatformNode);
         this.nodeList = null;
      }
      
      private function nodeAdded(node:StickyPlatformNode) : void
      {
         node.sticky.prevX = node.spatial.x;
         node.sticky.prevY = node.spatial.y;
      }
   }
}

