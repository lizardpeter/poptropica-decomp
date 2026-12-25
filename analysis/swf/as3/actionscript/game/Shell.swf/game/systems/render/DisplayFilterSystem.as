package game.systems.render
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.filters.BitmapFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.nodes.render.DisplayFilterNode;
   import game.systems.GameSystem;
   import game.util.BitmapUtils;
   
   public class DisplayFilterSystem extends GameSystem
   {
      
      public function DisplayFilterSystem()
      {
         super(DisplayFilterNode,updateNode,null,nodeRemoved);
         this._defaultPriority = 93;
      }
      
      private function updateNode(param1:DisplayFilterNode, param2:Number) : void
      {
         this.disposeBitmap(param1);
         var _loc5_:DisplayObject = param1.display.displayObject;
         var _loc6_:Rectangle = _loc5_.getBounds(_loc5_.parent);
         _loc6_.inflate(param1.filter.inflate.x,param1.filter.inflate.y);
         param1.filter.bitmap = BitmapUtils.createBitmap(_loc5_,1,_loc6_);
         param1.filter.bitmap.x = _loc6_.x;
         param1.filter.bitmap.y = _loc6_.y;
         var _loc4_:BitmapData = param1.filter.bitmap.bitmapData;
         for each(var _loc3_:BitmapFilter in param1.filter.filters)
         {
            _loc4_.applyFilter(_loc4_,_loc4_.rect,new Point(),_loc3_);
         }
         _loc5_.parent.addChildAt(param1.filter.bitmap,_loc5_.parent.getChildIndex(_loc5_) + 1);
      }
      
      private function nodeRemoved(param1:DisplayFilterNode) : void
      {
         this.disposeBitmap(param1);
      }
      
      private function disposeBitmap(param1:DisplayFilterNode) : void
      {
         if(param1.filter.bitmap)
         {
            param1.filter.bitmap.parent.removeChild(param1.filter.bitmap);
            param1.filter.bitmap.bitmapData.dispose();
            param1.filter.bitmap.bitmapData = null;
         }
      }
   }
}

