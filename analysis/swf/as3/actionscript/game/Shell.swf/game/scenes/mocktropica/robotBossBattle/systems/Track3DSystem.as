package game.scenes.mocktropica.robotBossBattle.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.mocktropica.robotBossBattle.nodes.Track3DNode;
   
   public class Track3DSystem extends System
   {
      
      private var trackNodes:NodeList;
      
      public function Track3DSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:Track3DNode = null;
         node = this.trackNodes.head as Track3DNode;
         while(node)
         {
            if(node.tracking.active != false)
            {
               node.moveTarget.setTarget(node.tracking._trackSpatial.x,node.tracking._trackSpatial.y,node.tracking._trackZ.z);
            }
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.trackNodes = systemManager.getNodeList(Track3DNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.trackNodes = null;
      }
   }
}

