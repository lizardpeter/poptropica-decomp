package game.systems.animation.procedural
{
   import game.components.animation.procedural.PerspectiveAnimation;
   import game.data.animation.procedural.PerspectiveAnimationLayerData;
   import game.nodes.animation.procedural.PerspectiveAnimationNode;
   import game.systems.GameSystem;
   
   public class PerspectiveAnimationSystem extends GameSystem
   {
      
      private var _baseTime:Number = 0.016666666666666666;
      
      public function PerspectiveAnimationSystem()
      {
         super(PerspectiveAnimationNode,updateNode);
         super._defaultPriority = 25;
      }
      
      private function updateNode(param1:PerspectiveAnimationNode, param2:Number) : void
      {
         var _loc6_:PerspectiveAnimationLayerData = null;
         var _loc3_:* = null;
         var _loc8_:Number = NaN;
         var _loc7_:PerspectiveAnimation = param1.perspectiveAnimation;
         var _loc4_:Vector.<PerspectiveAnimationLayerData> = _loc7_.layers;
         for each(_loc6_ in _loc4_)
         {
            _loc8_ = _loc6_.operation(_loc7_.frame);
            if(_loc6_.operationAbs)
            {
               _loc8_ = Math.abs(_loc8_);
            }
            _loc6_.displayObject[_loc6_.property] = _loc6_.offset + _loc6_.multiplier * _loc8_;
         }
         var _loc5_:Number = param2 / _baseTime;
         _loc7_.frame += _loc7_.step * _loc5_;
      }
   }
}

