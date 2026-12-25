package game.scenes.lands.shared.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.lands.shared.nodes.InputManagerNode;
   
   public class InputManagerSystem extends System
   {
      
      private var nodeList:NodeList;
      
      public function InputManagerSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:InputManagerNode = null;
         node = this.nodeList.head;
         while(node)
         {
            if(node.entity.sleeping)
            {
               if(node.input.paused == false)
               {
                  node.input.paused = true;
               }
            }
            else if(node.input.paused == true)
            {
               node.input.paused = false;
            }
            node = node.next;
         }
      }
      
      private function onNodeAdded(node:InputManagerNode) : void
      {
         if(node.entity.sleeping)
         {
            node.input.paused = true;
         }
      }
      
      private function onNodeRemoved(node:InputManagerNode) : void
      {
         node.input.paused = true;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:InputManagerNode = null;
         this.nodeList = systemManager.getNodeList(InputManagerNode);
         this.nodeList.nodeAdded.add(this.onNodeAdded);
         this.nodeList.nodeRemoved.add(this.onNodeRemoved);
         node = this.nodeList.head;
         while(node)
         {
            this.onNodeAdded(node);
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         var node:InputManagerNode = null;
         node = this.nodeList.head;
         while(node)
         {
            node.input.destroy();
            node = node.next;
         }
         systemManager.releaseNodeList(InputManagerNode);
      }
   }
}

