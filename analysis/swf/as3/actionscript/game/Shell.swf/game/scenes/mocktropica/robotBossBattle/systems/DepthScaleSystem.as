package game.scenes.mocktropica.robotBossBattle.systems
{
   import ash.core.Engine;
   import ash.core.Node;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.mocktropica.robotBossBattle.nodes.ZDepthScaleNode;
   
   public class DepthScaleSystem extends System
   {
      
      private var scaleNodes:NodeList;
      
      public function DepthScaleSystem()
      {
         super();
         this._defaultPriority = 81;
      }
      
      override public function update(time:Number) : void
      {
         var node:ZDepthScaleNode = null;
         node = this.scaleNodes.head;
         while(node)
         {
            if(!(node.sleep.sleeping || node.display.visible == false))
            {
               node.spatial.scaleX = node.spatial.scaleY = node.scaling.focus / (node.scaling.focus - node.zdepth.z);
            }
            node = node.next;
         }
      }
      
      private function nodeAdded(node:ZDepthScaleNode) : void
      {
         node.spatial.scaleX = node.spatial.scaleY = node.scaling.focus / (node.scaling.focus - node.zdepth.z);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:Node = null;
         super.addToEngine(systemManager);
         this.scaleNodes = systemManager.getNodeList(ZDepthScaleNode);
         this.scaleNodes.nodeAdded.add(this.nodeAdded);
         node = this.scaleNodes.head;
         while(node)
         {
            this.nodeAdded(node as ZDepthScaleNode);
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(ZDepthScaleNode);
         this.scaleNodes.nodeAdded.removeAll();
         this.scaleNodes = null;
         super.removeFromEngine(systemManager);
      }
   }
}

