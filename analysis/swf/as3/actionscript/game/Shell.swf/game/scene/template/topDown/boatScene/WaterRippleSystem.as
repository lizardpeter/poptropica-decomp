package game.scene.template.topDown.boatScene
{
   import game.managers.EntityPool;
   import game.systems.GameSystem;
   
   public class WaterRippleSystem extends GameSystem
   {
      
      private var _pool:EntityPool;
      
      private var _baseTime:Number = 0.016666666666666666;
      
      public function WaterRippleSystem(param1:EntityPool)
      {
         super(WaterRippleNode,updateNode);
         _pool = param1;
         super._defaultPriority = 15;
      }
      
      private function updateNode(param1:WaterRippleNode, param2:Number) : void
      {
         var _loc4_:Number = 1 - param1.waterRipple.motionFactor;
         var _loc6_:Number = param1.waterRipple.baseGrowthRate + param1.waterRipple.growRateMultiplier * _loc4_;
         var _loc3_:Number = param1.waterRipple.motionBasedFadeRate * _loc4_;
         var _loc5_:Number = Math.min(1,param2 / _baseTime);
         param1.spatial.scaleX += _loc6_ * _loc5_;
         param1.spatial.scaleY = param1.spatial.scaleX;
         param1.display.alpha -= (param1.waterRipple.baseFadeRate + _loc3_) * _loc5_;
         if(param1.display.alpha <= 0)
         {
            param1.entity.sleeping = true;
            param1.entity.ignoreGroupPause = true;
            _pool.release(param1.entity,"wake");
         }
      }
   }
}

