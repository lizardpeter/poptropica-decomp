package game.systems.motion
{
   import engine.components.Spatial;
   import game.components.motion.StretchSquash;
   import game.nodes.motion.StretchSquashNode;
   import game.systems.GameSystem;
   
   public class StretchSquashSystem extends GameSystem
   {
      
      public function StretchSquashSystem()
      {
         super(StretchSquashNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:StretchSquashNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc7_:int = 0;
         var _loc5_:StretchSquash = param1.stretchSquash;
         var _loc6_:Spatial = param1.spatial;
         if(_loc5_.active)
         {
            if(_loc5_._morphing)
            {
               if(_loc5_.anchorEdge == "bottom")
               {
                  param1.spatialOffset.y = (1 - param1.spatial.scaleY / param1.spatial.scale) * param1.edge.rectangle.bottom;
               }
               else if(_loc5_.anchorEdge == "top")
               {
                  param1.spatialOffset.y = (1 - param1.spatial.scaleY / param1.spatial.scale) * param1.edge.rectangle.top;
               }
               else if(_loc5_.anchorEdge == "left")
               {
                  param1.spatialOffset.x = (1 - param1.spatial.scaleX / param1.spatial.scale) * param1.edge.rectangle.right;
               }
               else if(_loc5_.anchorEdge == "left")
               {
                  param1.spatialOffset.x = (1 - param1.spatial.scaleX / param1.spatial.scale) * param1.edge.rectangle.left;
               }
            }
            else
            {
               _loc7_ = _loc6_.scaleX < 0 ? -1 : 1;
               if(_loc5_.state == "squash")
               {
                  if(_loc5_.axis == "y")
                  {
                     _loc3_ = 1 + (1 - _loc5_.scalePercent) * _loc5_.inverseRate;
                     _loc4_ = _loc5_.scalePercent;
                  }
                  else if(_loc5_.axis == "x")
                  {
                     _loc3_ = _loc5_.scalePercent;
                     _loc4_ = 1 + (1 - _loc5_.scalePercent) * _loc5_.inverseRate;
                  }
               }
               else if(_loc5_.state == "stretch")
               {
                  if(_loc5_.axis == "y")
                  {
                     _loc3_ = 1 - (1 - _loc5_.scalePercent) * _loc5_.inverseRate;
                     _loc4_ = 2 - _loc5_.scalePercent;
                  }
                  else if(_loc5_.axis == "x")
                  {
                     _loc3_ = 2 - _loc5_.scalePercent;
                     _loc4_ = 1 - (1 - _loc5_.scalePercent) * _loc5_.inverseRate;
                  }
               }
               else if(_loc5_.state == "original")
               {
                  _loc3_ = 1;
                  _loc4_ = 1;
               }
               _loc3_ = param1.spatial.scale * _loc3_ * _loc7_;
               _loc4_ = param1.spatial.scale * _loc4_;
               param1.tween.to(param1.spatial,_loc5_.duration,{
                  "scaleX":_loc3_,
                  "ease":_loc5_.transition,
                  "onComplete":_loc5_.stateComplete
               },"xTween");
               param1.tween.to(param1.spatial,_loc5_.duration,{
                  "scaleY":_loc4_,
                  "ease":_loc5_.transition
               },"yTween");
               _loc5_._morphing = true;
            }
         }
      }
   }
}

