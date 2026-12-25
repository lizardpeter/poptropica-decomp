package game.scenes.virusHunter.condoInterior.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.components.entity.Sleep;
   import game.scenes.virusHunter.condoInterior.nodes.SimpleUpdateNode;
   import game.util.EntityUtils;
   
   public class SimpleUpdateSystem extends System
   {
      
      private var updateList:NodeList;
      
      public function SimpleUpdateSystem()
      {
         super();
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:SimpleUpdateNode = null;
         this.updateList = systemManager.getNodeList(SimpleUpdateNode);
         this.updateList.nodeAdded.add(this.nodeAdded);
         node = this.updateList.head;
         while(node)
         {
            this.nodeAdded(node);
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.updateList.nodeAdded.remove(this.nodeAdded);
         systemManager.releaseNodeList(SimpleUpdateNode);
         this.updateList = null;
      }
      
      override public function update(time:Number) : void
      {
         var node:SimpleUpdateNode = null;
         node = this.updateList.head;
         while(node)
         {
            if(!(EntityUtils.sleeping(node.entity) || node.updater.paused))
            {
               node.updater.update(time);
            }
            node = node.next;
         }
      }
      
      private function nodeAdded(node:SimpleUpdateNode) : void
      {
         var sleep:Sleep = node.entity.get(Sleep);
         if(sleep == null)
         {
            node.entity.add(new Sleep(false,true));
         }
      }
   }
}

