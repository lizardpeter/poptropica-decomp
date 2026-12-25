package game.systems.render
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.nodes.render.LightOverlayNode;
   import game.nodes.render.LightRangeNode;
   import game.systems.GameSystem;
   
   public class LightRangeSystem extends GameSystem
   {
      
      private var _lightOverlayNodes:NodeList;
      
      public function LightRangeSystem()
      {
         super(LightRangeNode,updateNode,nodeAdded);
         super._defaultPriority = 15;
      }
      
      private function updateNode(param1:LightRangeNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(_lightOverlayNodes != null)
         {
            _loc3_ = param1.spatial.y;
            if(param1.lightRange.horizontalRange)
            {
               _loc3_ = param1.spatial.x;
            }
            if(_loc3_ > param1.lightRange.min)
            {
               _loc4_ = param1.lightRange.max - _loc3_;
               _loc5_ = _loc4_ / param1.lightRange.range;
               LightOverlayNode(_lightOverlayNodes.head).lightOverlay.darkAlpha = param1.light.darkAlpha = Math.min(param1.lightRange.maxDarkAlpha,(1 - _loc5_) * param1.lightRange.baseDarkAlpha);
               param1.light.lightAlpha = Math.min(param1.lightRange.maxLightAlpha,(1 - _loc5_) * param1.lightRange.baseLightAlpha);
               param1.light.radius = Math.max(param1.lightRange.minRadius,param1.lightRange.baseRadius * _loc5_);
            }
         }
      }
      
      private function nodeAdded(param1:LightRangeNode) : void
      {
         param1.lightRange.baseDarkAlpha = param1.light.darkAlpha;
         param1.lightRange.baseLightAlpha = param1.light.lightAlpha;
         param1.lightRange.baseRadius = param1.light.radius;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         super.removeFromEngine(param1);
         _lightOverlayNodes = null;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _lightOverlayNodes = param1.getNodeList(LightOverlayNode);
         super.addToEngine(param1);
      }
   }
}

