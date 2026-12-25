package game.scenes.carnival.shared.ferrisWheel.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.scenes.carnival.shared.ferrisWheel.components.StickToEntity;
   import game.scenes.carnival.shared.ferrisWheel.nodes.StickToEntityNode;
   import game.util.EntityUtils;
   
   public class StickToEntitySystem extends System
   {
      
      private const DEG_PER_RAD:Number = 57.29577951308232;
      
      private const RAD_PER_DEG:Number = 0.017453292519943295;
      
      private var nodeList:NodeList;
      
      private var colliders:NodeList;
      
      public function StickToEntitySystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var spatial:Spatial = null;
         var stickTo:Spatial = null;
         var cos:Number = NaN;
         var sin:Number = NaN;
         var stick:StickToEntity = null;
         var node:StickToEntityNode = null;
         node = this.nodeList.head;
         while(node)
         {
            if(!EntityUtils.sleeping(node.entity))
            {
               spatial = node.spatial;
               stick = node.stick;
               stickTo = stick.entitySpatial;
               cos = Math.cos(stickTo.rotation * 0.017453292519943295);
               sin = Math.sin(stickTo.rotation * 0.017453292519943295);
               spatial.x = stickTo.x + stick.offsetX * cos - stick.offsetY * sin;
               spatial.y = stickTo.y + stick.offsetX * sin + stick.offsetY * cos;
               spatial.rotation = stickTo.rotation;
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:StickToEntityNode = null;
         this.nodeList = systemManager.getNodeList(StickToEntityNode);
         node = this.nodeList.head;
         while(node)
         {
            this.nodeAdded(node);
            node = node.next;
         }
         this.nodeList.nodeAdded.add(this.nodeAdded);
         this.nodeList.nodeRemoved.add(this.nodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(StickToEntityNode);
         this.nodeList = null;
      }
      
      private function nodeAdded(node:StickToEntityNode) : void
      {
      }
      
      private function nodeRemoved(node:StickToEntityNode) : void
      {
         node.stick.entity = null;
         node.stick.entitySpatial = null;
      }
   }
}

