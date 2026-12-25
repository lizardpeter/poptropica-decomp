package game.scenes.carnival.shared.ferrisWheel.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import game.scenes.carnival.shared.ferrisWheel.components.RotationTarget;
   import game.scenes.carnival.shared.ferrisWheel.nodes.RotationTargetNode;
   import game.util.EntityUtils;
   
   public class RotationTargetSystem extends System
   {
      
      private const DEG_PER_RAD:Number = 57.29577951308232;
      
      private const RAD_PER_DEG:Number = 0.017453292519943295;
      
      private var nodeList:NodeList;
      
      public function RotationTargetSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:RotationTargetNode = null;
         node = this.nodeList.head;
         while(node)
         {
            if(!(EntityUtils.sleeping(node.entity) || node.target.enabled == false))
            {
               if(node.target.useVelocityTarget)
               {
                  this.doVelocityTarget(node,time);
               }
               else
               {
                  this.doAngleTarget(node,time);
               }
            }
            node = node.next;
         }
      }
      
      private function doVelocityTarget(node:RotationTargetNode, time:Number) : void
      {
         var delta:Number = node.target.rotationVelocity - node.motion.rotationVelocity;
         var maxChange:Number = node.target.maxAngularAcceleration * time;
         if(Math.abs(delta) <= maxChange)
         {
            node.motion.rotationVelocity = node.target.rotationVelocity;
            if(node.target.autoRemove)
            {
               node.entity.remove(RotationTarget);
            }
            else if(node.target.autoDisable)
            {
               node.target.enabled = false;
            }
         }
         else if(delta > 0)
         {
            node.motion.rotationVelocity += maxChange;
         }
         else
         {
            node.motion.rotationVelocity -= maxChange;
         }
      }
      
      private function doAngleTarget(node:RotationTargetNode, time:Number) : void
      {
         var motion:Motion = node.motion;
         var target:RotationTarget = node.target;
         var delta:Number = target.rotation - node.spatial.rotation;
         if(Math.abs(delta) < target.stopRadius && Math.abs(motion.rotationVelocity) < 10)
         {
            motion.rotationAcceleration = 0;
            motion.rotationVelocity = 0;
            target.enabled = false;
            target.onReachedTarget.dispatch(node.entity);
            return;
         }
         if(delta < 0 && motion.rotationVelocity > 0)
         {
            delta += 360;
         }
         else if(delta > 0 && motion.rotationVelocity < 0)
         {
            delta -= 360;
         }
         if(Math.abs(motion.rotationVelocity) < 20 && Math.abs(motion.rotationVelocity) * 3 < Math.abs(delta))
         {
            if(delta > 0)
            {
               motion.rotationAcceleration = target.maxAngularAcceleration;
            }
            else
            {
               motion.rotationAcceleration = -target.maxAngularAcceleration;
            }
            return;
         }
         var stopDist:Number = 0.5 * motion.rotationVelocity * motion.rotationVelocity / target.maxAngularAcceleration;
         if(delta > 0)
         {
            motion.rotationAcceleration = -0.5 * motion.rotationVelocity * motion.rotationVelocity / delta;
         }
         else
         {
            motion.rotationAcceleration = 0.5 * motion.rotationVelocity * motion.rotationVelocity / delta;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:RotationTargetNode = null;
         this.nodeList = systemManager.getNodeList(RotationTargetNode);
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
         systemManager.releaseNodeList(RotationTargetNode);
         this.nodeList = null;
      }
      
      private function nodeAdded(node:RotationTargetNode) : void
      {
      }
      
      private function nodeRemoved(node:RotationTargetNode) : void
      {
      }
   }
}

