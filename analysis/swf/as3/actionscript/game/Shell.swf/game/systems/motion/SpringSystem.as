package game.systems.motion
{
   import ash.core.Engine;
   import engine.components.Spatial;
   import game.components.motion.Spring;
   import game.nodes.motion.SpringNode;
   import game.systems.GameSystem;
   
   public class SpringSystem extends GameSystem
   {
      
      public function SpringSystem()
      {
         super(SpringNode,updateNode,nodeAdded);
         super._defaultPriority = 10;
         super.fixedTimestep = 0.016666666666666666;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SpringNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:SpringNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Spatial = param1.spatial;
         var _loc3_:Spring = param1.spring;
         var _loc7_:Number = _loc3_.spring;
         var _loc8_:Number = _loc3_.damp;
         _loc4_ = _loc3_.leader.x + _loc3_.offsetX + _loc3_.offsetXOffset - _loc6_.x;
         _loc5_ = _loc3_.leader.y + _loc3_.offsetY + _loc3_.offsetYOffset - _loc6_.y;
         if(Math.abs(_loc4_) < _loc3_.threshold && Math.abs(_loc5_) < _loc3_.threshold && Math.abs(_loc3_._velocity.x) < _loc3_.threshold && Math.abs(_loc3_._velocity.y) < _loc3_.threshold)
         {
            _loc6_.x = _loc3_.leader.x + _loc3_.offsetX + _loc3_.offsetXOffset;
            _loc6_.y = _loc3_.leader.y + _loc3_.offsetY + _loc3_.offsetYOffset;
            if(_loc3_.reachedLeader.numListeners > 0)
            {
               _loc3_.reachedLeader.dispatch();
            }
         }
         else
         {
            _loc3_._velocity.x += _loc4_ * _loc7_;
            _loc3_._velocity.y += _loc5_ * _loc7_;
            _loc3_._velocity.x *= _loc8_;
            _loc3_._velocity.y *= _loc8_;
            _loc6_.x += _loc3_._velocity.x;
            _loc6_.y += _loc3_._velocity.y;
            if(_loc3_.rotateByVelocity)
            {
               _loc6_.rotation = _loc3_._velocity.x * _loc3_.rotateRatio;
            }
            else if(_loc3_.rotateByLeader)
            {
               _loc6_.rotation = _loc3_.leader.rotation * _loc3_.rotateRatio;
            }
         }
      }
      
      private function nodeAdded(param1:SpringNode) : void
      {
         if(param1.spring.startPositioned)
         {
            param1.spatial.x = param1.spring.leader.x + param1.spring.offsetX + param1.spring.offsetXOffset;
            param1.spatial.y = param1.spring.leader.y + param1.spring.offsetY + param1.spring.offsetYOffset;
            if(param1.spring.rotateByLeader)
            {
               param1.spatial.rotation = param1.spring.leader.rotation;
            }
         }
      }
   }
}

