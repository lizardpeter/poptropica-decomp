package game.scenes.mocktropica.robotBossBattle.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.geom.Vector3D;
   import game.scenes.mocktropica.robotBossBattle.components.Motion3D;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthNumber;
   import game.scenes.mocktropica.robotBossBattle.nodes.Motion3DNode;
   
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
         var spatial:Spatial = node.spatial;
         var zdepth:ZDepthNumber = node.zdepth;
         var velocity:Vector3D = motion.velocity;
         velocity.x = velocity.x - motion.friction * velocity.x * time;
         velocity.y -= motion.friction * velocity.y * time;
         velocity.z -= motion.friction * velocity.z * time;
         if(motion.acceleration.length > motion.maxAcceleration)
         {
            motion.acceleration.scaleBy(motion.maxAcceleration / motion.acceleration.length);
         }
         velocity.x += motion.acceleration.x * time;
         velocity.y += motion.acceleration.y * time;
         velocity.z += motion.acceleration.z * time;
         motion.acceleration.setTo(0,0,0);
         spatial.x += velocity.x * time;
         spatial.y += velocity.y * time;
         zdepth.z += velocity.z * time;
         if(motion.omega != 0)
         {
            spatial.rotation += 180 / 3.141592653589793 * motion.omega * time;
         }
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

