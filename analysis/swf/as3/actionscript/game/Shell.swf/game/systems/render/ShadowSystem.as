package game.systems.render
{
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import game.components.render.Shadow;
   import game.nodes.render.ShadowNode;
   import game.systems.GameSystem;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PointUtils;
   
   public class ShadowSystem extends GameSystem
   {
      
      public function ShadowSystem()
      {
         super(ShadowNode,updateNode,addNode,removeNode);
      }
      
      private function addNode(param1:ShadowNode) : void
      {
         var _loc4_:DisplayGroup = param1.entity.group as DisplayGroup;
         var _loc3_:Array = [0,0,0,0,0];
         _loc3_ = _loc3_.concat([0,0,0,0,0]);
         _loc3_ = _loc3_.concat([0,0,0,0,0]);
         _loc3_ = _loc3_.concat([0,0,0,1,0]);
         param1.display.displayObject.filters = [new ColorMatrixFilter(_loc3_)];
         var _loc2_:Sprite = BitmapUtils.createBitmapSprite(param1.display.displayObject,param1.shadow.quality);
         param1.display.displayObject.filters = [];
         param1.shadow.shadow = EntityUtils.createSpatialEntity(_loc4_,_loc2_,param1.display.container);
         param1.shadow.source = new FollowTarget(param1.spatial,1);
         param1.shadow.source.offset = new Point(param1.shadow.offSetX,param1.shadow.offSetY);
         param1.shadow.source.properties = new <String>["x","y","rotation"];
         param1.shadow.display = param1.shadow.shadow.get(Display);
         param1.shadow.spatial = param1.shadow.shadow.get(Spatial);
         param1.shadow.shadow.add(param1.shadow.source);
         DisplayUtils.moveToOverUnder(param1.shadow.display.displayObject,param1.display.displayObject,false);
      }
      
      private function removeNode(param1:ShadowNode) : void
      {
         var _loc2_:Bitmap = param1.shadow.display.displayObject.getChildAt(0);
         _loc2_.bitmapData.dispose();
         param1.entity.group.removeEntity(param1.shadow.shadow);
         param1.shadow.shadow = null;
         param1.shadow.spatial = null;
         param1.shadow.display = null;
         param1.shadow.source = null;
      }
      
      private function updateNode(param1:ShadowNode, param2:Number) : void
      {
         if(param1.timeline)
         {
            if(param1.timeline.playing)
            {
               updateShadowImage(param1);
            }
         }
         var _loc3_:Shadow = param1.shadow;
         var _loc5_:Number = _loc3_.maxAlpha - _loc3_.minAlpha;
         var _loc4_:Point = new Point(_loc3_.offSetX,_loc3_.offSetY);
         if(param1.lightSource)
         {
            _loc4_ = _loc4_.add(new Point(param1.lightSource.target.x - _loc3_.source.target.x,param1.lightSource.target.y - _loc3_.source.target.y));
         }
         _loc3_.source.offset = PointUtils.times(_loc4_,_loc3_.minAlpha + _loc5_ * _loc3_.median);
         _loc3_.display.alpha = 1 - (_loc3_.minAlpha + _loc5_ * _loc3_.median);
         var _loc6_:Number = _loc3_.scaleGrowth * _loc3_.median;
         _loc3_.spatial.scaleX = param1.spatial.scaleX > 0 ? param1.spatial.scaleX + _loc6_ : param1.spatial.scaleX - _loc6_;
         _loc3_.spatial.scaleY = param1.spatial.scaleY > 0 ? param1.spatial.scaleY + _loc6_ : param1.spatial.scaleY - _loc6_;
      }
      
      private function updateShadowImage(param1:ShadowNode) : void
      {
         var _loc2_:Bitmap = param1.shadow.display.displayObject.getChildAt(0);
         _loc2_.bitmapData.dispose();
         var _loc3_:Array = [0,0,0,0,0];
         _loc3_ = _loc3_.concat([0,0,0,0,0]);
         _loc3_ = _loc3_.concat([0,0,0,0,0]);
         _loc3_ = _loc3_.concat([0,0,0,1,0]);
         param1.display.displayObject.filters = [new ColorMatrixFilter(_loc3_)];
         _loc2_.bitmapData = BitmapUtils.createBitmapData(param1.display.displayObject,param1.shadow.quality);
         param1.display.displayObject.filters = [];
      }
   }
}

