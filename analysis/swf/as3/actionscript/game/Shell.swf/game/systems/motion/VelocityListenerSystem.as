package game.systems.motion
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import game.nodes.motion.VelocityListenerNode;
   
   public class VelocityListenerSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function VelocityListenerSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(VelocityListenerNode);
         _nodes.nodeRemoved.add(nodeRemoved);
         super._defaultPriority = 2;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:VelocityListenerNode = null;
         var _loc3_:Motion = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            _loc3_ = _loc2_.motion;
            if(_loc2_.velocityListener.alwaysOn)
            {
               _loc2_.velocityListener.velocityHandler.dispatch(_loc3_.velocity);
            }
            else if(_loc2_.velocityListener.prevVelocityX != _loc3_.velocity.x || _loc2_.velocityListener.prevVelocityY != _loc3_.velocity.y)
            {
               _loc2_.velocityListener.velocityHandler.dispatch(_loc3_.velocity);
            }
            _loc2_.velocityListener.prevVelocityX = _loc3_.velocity.x;
            _loc2_.velocityListener.prevVelocityY = _loc3_.velocity.y;
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(VelocityListenerNode);
         _nodes = null;
      }
      
      private function nodeRemoved(param1:VelocityListenerNode) : void
      {
         param1.velocityListener.removeSignal();
      }
   }
}

