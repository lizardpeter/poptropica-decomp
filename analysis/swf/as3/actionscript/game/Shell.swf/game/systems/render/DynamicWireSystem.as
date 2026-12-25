package game.systems.render
{
   import flash.geom.Point;
   import game.nodes.render.DynamicWireNode;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   import game.util.PointUtils;
   
   public class DynamicWireSystem extends GameSystem
   {
      
      public function DynamicWireSystem()
      {
         super(DynamicWireNode,updateNode,addedNode,removeNode);
         super._defaultPriority = 14;
      }
      
      private function addedNode(param1:DynamicWireNode) : void
      {
         param1.display.container.addChild(param1.wire.wireSprite);
         DisplayUtils.moveToOverUnder(param1.wire.wireSprite,param1.display.displayObject,false);
      }
      
      private function removeNode(param1:DynamicWireNode) : void
      {
         param1.display.container.removeChild(param1.wire.wireSprite);
      }
      
      private function updateNode(param1:DynamicWireNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Point = null;
         if(param1.wire.active)
         {
            param1.wire.startPoint.x = param1.spatial.x;
            param1.wire.startPoint.y = param1.spatial.y;
            param1.wire.endPoint.x = param1.target.target.x;
            param1.wire.endPoint.y = param1.target.target.y;
            if(param1.target.addition)
            {
               param1.wire.endPoint.x += param1.target.addition.x;
               param1.wire.endPoint.y += param1.target.addition.y;
            }
            if(param1.wire.startPoint.x == param1.wire.previousStart.x && param1.wire.startPoint.y == param1.wire.previousStart.y && param1.wire.endPoint.x == param1.wire.previousEnd.x && param1.wire.endPoint.y == param1.wire.previousEnd.y)
            {
               return;
            }
            param1.wire.previousEnd = new Point(param1.wire.endPoint.x,param1.wire.endPoint.y);
            param1.wire.previousStart = new Point(param1.wire.startPoint.x,param1.wire.startPoint.y);
            _loc4_ = Math.max(0,param1.wire.wireLength - Point.distance(param1.wire.startPoint,param1.wire.endPoint)) + param1.wire.droop;
            _loc3_ = param1.wire.startPoint.add(param1.wire.endPoint);
            _loc3_ = PointUtils.times(_loc3_,0.5);
            _loc3_.y += _loc4_;
            param1.wire.wireSprite.graphics.clear();
            if(param1.wire.outlineColor != param1.wire.wireColor && param1.wire.outlineThickness > 0)
            {
               param1.wire.wireSprite.graphics.lineStyle(param1.wire.outlineThickness,param1.wire.outlineColor);
               param1.wire.wireSprite.graphics.moveTo(param1.wire.startPoint.x,param1.wire.startPoint.y);
               param1.wire.wireSprite.graphics.curveTo(_loc3_.x,_loc3_.y,param1.wire.endPoint.x,param1.wire.endPoint.y);
            }
            param1.wire.wireSprite.graphics.lineStyle(param1.wire.wireThickness,param1.wire.wireColor);
            param1.wire.wireSprite.graphics.moveTo(param1.wire.startPoint.x,param1.wire.startPoint.y);
            param1.wire.wireSprite.graphics.curveTo(_loc3_.x,_loc3_.y,param1.wire.endPoint.x,param1.wire.endPoint.y);
         }
      }
   }
}

