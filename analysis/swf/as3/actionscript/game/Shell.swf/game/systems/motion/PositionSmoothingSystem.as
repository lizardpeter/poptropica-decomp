package game.systems.motion
{
   import ash.core.Engine;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.nodes.motion.PositionSmoothingNode;
   import game.systems.GameSystem;
   
   public class PositionSmoothingSystem extends GameSystem
   {
      
      public function PositionSmoothingSystem()
      {
         super(PositionSmoothingNode,updateNode,nodeAdded);
      }
      
      private function nodeAdded(param1:PositionSmoothingNode) : void
      {
         var _loc3_:Spatial = param1.spatial;
         var _loc2_:Motion = param1.motion;
         _loc2_._x = _loc2_.previousX = _loc3_.x;
         _loc2_._y = _loc2_.previousY = _loc3_.y;
         _loc2_._rotation = _loc2_.previousRotation = _loc3_.rotation;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(PositionSmoothingNode);
         super.removeFromEngine(param1);
      }
      
      private function updateNode(param1:PositionSmoothingNode, param2:Number) : void
      {
         var _loc4_:Spatial = param1.spatial;
         var _loc3_:Motion = param1.motion;
         if(!_loc3_.smoothPosition || !super.systemManager.fixedTimestepUpdates)
         {
            _loc4_._x = _loc3_.x;
            _loc4_._y = _loc3_.y;
            _loc4_._rotation = _loc3_.rotation;
            _loc4_._invalidate = true;
            return;
         }
         if(_loc4_._updateX)
         {
            _loc3_.previousX = _loc3_._x = _loc4_.x;
            _loc4_._updateX = false;
         }
         else if(_loc3_.x != _loc3_.previousX)
         {
            _loc4_._x = smoothValue(_loc3_.x,_loc3_.previousX);
            _loc4_._invalidate = true;
         }
         else if(_loc3_._updateX)
         {
            _loc4_._x = _loc3_.x;
            _loc4_._invalidate = true;
            _loc3_._updateX = false;
         }
         if(_loc4_._updateY)
         {
            _loc3_.previousY = _loc3_._y = _loc4_.y;
            _loc4_._updateY = false;
         }
         else if(_loc3_.y != _loc3_.previousY)
         {
            _loc4_._y = smoothValue(_loc3_.y,_loc3_.previousY);
            _loc4_._invalidate = true;
         }
         else if(_loc3_._updateY)
         {
            _loc4_._y = _loc3_.y;
            _loc3_._updateY = false;
            _loc4_._invalidate = true;
         }
         if(_loc4_._updateRotation)
         {
            _loc3_.previousRotation = _loc3_._rotation = _loc4_.rotation;
            _loc4_._updateRotation = false;
         }
         else if(_loc3_.rotation != _loc3_.previousRotation)
         {
            _loc4_._rotation = smoothValue(_loc3_.rotation,_loc3_.previousRotation);
            _loc4_._invalidate = true;
         }
         else if(_loc3_._updateRotation)
         {
            _loc4_._rotation = _loc3_.rotation;
            _loc3_._updateRotation = false;
            _loc4_._invalidate = true;
         }
      }
      
      private function smoothValue(param1:Number, param2:Number) : Number
      {
         var _loc4_:Number = Number(super.systemManager.fixedTimestepAccumulatorRatio["motion"]);
         if(isNaN(_loc4_))
         {
            _loc4_ = 0;
         }
         var _loc3_:Number = 1 - _loc4_;
         if(isNaN(param2))
         {
            return param1;
         }
         return _loc4_ * param1 + _loc3_ * param2;
      }
   }
}

