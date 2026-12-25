package game.scenes.carnival.shared.game3d.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.geom.Vector3D;
   import game.scenes.carnival.shared.game3d.components.Motion3D;
   import game.scenes.carnival.shared.game3d.components.Spatial3D;
   import game.scenes.carnival.shared.game3d.nodes.Motion3DNode;
   
   public class Motion3DSystem extends System
   {
      
      private var motionNodes:NodeList;
      
      public function Motion3DSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:Motion3DNode = null;
         node = this.motionNodes.head as Motion3DNode;
         while(node)
         {
            this.updateNode(node,time);
            node = node.next;
         }
      }
      
      public function updateNode(node:Motion3DNode, time:Number) : void
      {
         var motion:Motion3D = node.motion;
         var spatial:Spatial3D = node.spatial;
         var velocity:Vector3D = motion.velocity;
         velocity.x = velocity.x + (motion.acceleration.x - motion.drag * velocity.x) * time;
         velocity.y += (motion.acceleration.y - motion.drag * velocity.y) * time;
         velocity.z += (motion.acceleration.z - motion.drag * velocity.z) * time;
         motion.acceleration.setTo(0,0,0);
         spatial.x += velocity.x * time;
         spatial.y += velocity.y * time;
         spatial.z += velocity.z * time;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.motionNodes = systemManager.getNodeList(Motion3DNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         this.motionNodes.nodeAdded.removeAll();
         this.motionNodes = null;
      }
   }
}

