package game.scenes.carnival.shared.ferrisWheel.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisArm;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisAxle;
   import game.scenes.carnival.shared.ferrisWheel.components.FerrisSwing;
   import game.scenes.carnival.shared.ferrisWheel.nodes.FerrisArmNode;
   import game.scenes.carnival.shared.ferrisWheel.nodes.FerrisSwingNode;
   import game.scenes.carnival.shared.ferrisWheel.nodes.FerrisWheelNode;
   
   public class FerrisWheelSystem extends System
   {
      
      private const DEG_PER_RAD:Number = 57.29577951308232;
      
      private const RAD_PER_DEG:Number = 0.017453292519943295;
      
      private var armList:NodeList;
      
      private var swingList:NodeList;
      
      private var axleList:NodeList;
      
      public function FerrisWheelSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:FerrisWheelNode = null;
         var armNode:FerrisArmNode = null;
         var swingNode:FerrisSwingNode = null;
         node = this.axleList.head;
         while(node)
         {
            this.updateWheel(node,time);
            node = node.next;
         }
         armNode = this.armList.head;
         while(armNode)
         {
            this.updateArm(armNode);
            armNode = armNode.next;
         }
         swingNode = this.swingList.head;
         while(swingNode)
         {
            this.updateSwing(swingNode,time);
            swingNode = swingNode.next;
         }
      }
      
      private function updateWheel(node:FerrisWheelNode, time:Number) : void
      {
         node.axle.theta = node.spatial.rotation * 0.017453292519943295;
         node.axle._angularVelocity = node.motion.rotationVelocity * 0.017453292519943295;
      }
      
      private function updateArm(node:FerrisArmNode) : void
      {
         var axle:FerrisAxle = node.axle;
         var arm:FerrisArm = node.arm;
         var angle:Number = axle.theta + arm.axisAngle;
         var cos:Number = Math.cos(angle);
         var sin:Number = Math.sin(angle);
         var dx:Number = arm.radius * cos;
         var dy:Number = arm.radius * sin;
         var spatial:Spatial = node.spatial;
         spatial.x = axle.x + dx;
         spatial.y = axle.y + dy;
         spatial.rotation = 57.29577951308232 * angle;
      }
      
      private function updateSwing(node:FerrisSwingNode, time:Number) : void
      {
         var axle:FerrisAxle = node.axle;
         var swing:FerrisSwing = node.swing;
         var armAngle:Number = axle.theta + swing.axisAngle;
         var dx:Number = swing.radius * Math.cos(armAngle);
         var dy:Number = swing.radius * Math.sin(armAngle);
         var spatial:Spatial = node.spatial;
         spatial.x = axle.x + dx;
         spatial.y = axle.y + dy;
         spatial.rotation = -axle._angularVelocity * 8 * Math.sin(armAngle);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var ferrisNode:FerrisWheelNode = null;
         var armNode:FerrisArmNode = null;
         var node:FerrisSwingNode = null;
         this.axleList = systemManager.getNodeList(FerrisWheelNode);
         ferrisNode = this.axleList.head;
         while(ferrisNode)
         {
            this.axleAdded(ferrisNode);
            ferrisNode = ferrisNode.next;
         }
         this.axleList.nodeAdded.add(this.axleAdded);
         this.axleList.nodeRemoved.add(this.axleRemoved);
         this.armList = systemManager.getNodeList(FerrisArmNode);
         this.armList.nodeAdded.add(this.armAdded);
         armNode = this.armList.head;
         while(armNode)
         {
            this.armAdded(armNode);
            armNode = armNode.next;
         }
         this.swingList = systemManager.getNodeList(FerrisSwingNode);
         this.swingList.nodeAdded.add(this.swingAdded);
         node = this.swingList.head;
         while(node)
         {
            this.swingAdded(node);
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(FerrisWheelNode);
         systemManager.releaseNodeList(FerrisArmNode);
         systemManager.releaseNodeList(FerrisSwingNode);
         this.swingList = null;
         this.armList = null;
         this.axleList = null;
      }
      
      private function axleAdded(node:FerrisWheelNode) : void
      {
         node.axle._angularVelocity = node.motion.rotationVelocity;
      }
      
      private function axleRemoved(node:FerrisWheelNode) : void
      {
      }
      
      private function armAdded(node:FerrisArmNode) : void
      {
         var arm:FerrisArm = node.arm;
         var spatial:Spatial = node.spatial;
         var dx:Number = spatial.x - node.axle.x;
         var dy:Number = spatial.y - node.axle.y;
         arm.radius = Math.sqrt(dx * dx + dy * dy);
         var dtheta:Number = Math.atan2(dy,dx) - node.axle.theta;
         if(dtheta > 3.141592653589793)
         {
            dtheta -= 2 * 3.141592653589793;
         }
         else if(dtheta < -3.141592653589793)
         {
            dtheta += 2 * 3.141592653589793;
         }
         arm.axisAngle = dtheta;
      }
      
      private function swingAdded(node:FerrisSwingNode) : void
      {
         var d:DisplayObjectContainer = null;
         var bounds:Rectangle = null;
         var swing:FerrisSwing = node.swing;
         var spatial:Spatial = node.spatial;
         var dx:Number = spatial.x - node.axle.x;
         var dy:Number = spatial.y - node.axle.y;
         swing.radius = Math.sqrt(dx * dx + dy * dy);
         var dtheta:Number = Math.atan2(dy,dx) - node.axle.theta;
         if(dtheta > 3.141592653589793)
         {
            dtheta -= 2 * 3.141592653589793;
         }
         else if(dtheta < -3.141592653589793)
         {
            dtheta += 2 * 3.141592653589793;
         }
         swing.axisAngle = dtheta;
         if(swing.centerOfMass == null)
         {
            d = node.display.displayObject;
            bounds = d.getBounds(d);
            swing.centerOfMass = new Point(bounds.left + node.spatial.width / 2,bounds.top + node.spatial.height / 2);
         }
      }
   }
}

