package game.scenes.carnival.shared.game3d.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.geom.Vector3D;
   import game.scenes.carnival.shared.game3d.components.ConstantForce3D;
   import game.scenes.carnival.shared.game3d.nodes.ConstantForceNode;
   
   public class ConstantForceSystem extends System
   {
      
      private var forceNodes:NodeList;
      
      public function ConstantForceSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var force:ConstantForce3D = null;
         var accel:Vector3D = null;
         var node:ConstantForceNode = null;
         node = this.forceNodes.head as ConstantForceNode;
         while(node)
         {
            accel = node.motion.acceleration;
            force = node.force;
            accel.x += force.x;
            accel.y += force.y;
            accel.z += force.z;
            node = node.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         this.forceNodes = systemManager.getNodeList(ConstantForceNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(ConstantForceNode);
         this.forceNodes = null;
      }
   }
}

