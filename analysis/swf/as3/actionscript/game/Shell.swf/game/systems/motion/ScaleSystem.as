package game.systems.motion
{
   import ash.core.Engine;
   import engine.components.Spatial;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.ScaleTargetNode;
   import game.systems.GameSystem;
   
   public class ScaleSystem extends GameSystem
   {
      
      public function ScaleSystem()
      {
         super(ScaleTargetNode,updateNode,nodeAdded);
         super._defaultPriority = 2;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function nodeAdded(param1:ScaleTargetNode) : void
      {
         if(isNaN(param1.scaleTarget.target))
         {
            param1.scaleTarget.target = param1.spatial.scale;
         }
      }
      
      private function updateNode(param1:ScaleTargetNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc4_:Edge = null;
         var _loc6_:Spatial = param1.spatial;
         var _loc5_:Number = param1.scaleTarget.target;
         if(_loc6_.scale != _loc5_)
         {
            _loc3_ = _loc5_ - _loc6_.scale;
            if(Math.abs(_loc3_) <= param1.scaleTarget.scaleStep * param2)
            {
               _loc7_ = _loc5_;
            }
            else if(_loc5_ < _loc6_.scale)
            {
               _loc7_ = _loc6_.scale - param1.scaleTarget.scaleStep * param2;
            }
            else if(_loc5_ > _loc6_.scale)
            {
               _loc7_ = _loc6_.scale + param1.scaleTarget.scaleStep * param2;
            }
            _loc4_ = param1.entity.get(Edge);
            if(_loc4_ != null && _loc6_.scale != 0)
            {
               _loc6_.y += Math.ceil(_loc4_.rectangle.bottom - _loc4_.unscaled.bottom * _loc7_);
            }
            _loc6_.scale = _loc7_;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ScaleTargetNode);
      }
   }
}

