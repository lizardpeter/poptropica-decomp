package game.systems.ui
{
   import engine.components.Spatial;
   import flash.geom.Rectangle;
   import game.components.ui.GridSlot;
   import game.nodes.ui.GridSlotNode;
   import game.systems.GameSystem;
   
   public class GridSlotSystem extends GameSystem
   {
      
      public function GridSlotSystem()
      {
         super(GridSlotNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:GridSlotNode, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:GridSlot = param1.gridSlot;
         if(_loc4_.invalidate)
         {
            _loc4_.invalidate = false;
            if(_loc4_.activate)
            {
               if(_loc4_.resize)
               {
                  _loc4_.resize = false;
                  _loc3_ = _loc4_.slotRect.width / param1.edge.unscaled.width;
                  param1.spatial.scale = _loc3_;
               }
               _loc4_.activate = false;
               _loc4_.reposition = false;
               updatePosition(param1);
               _loc4_.onActivated.dispatch(param1.entity);
            }
            else if(_loc4_.deactivate)
            {
               _loc4_.deactivate = false;
               _loc4_.onDeactivated.dispatch(param1.entity);
            }
            else if(_loc4_.reposition)
            {
               _loc4_.reposition = false;
               updatePosition(param1);
            }
         }
      }
      
      private function updatePosition(param1:GridSlotNode) : void
      {
         var _loc4_:Spatial = param1.spatial;
         var _loc3_:GridSlot = param1.gridSlot;
         var _loc2_:Rectangle = _loc3_.slotRect;
         _loc4_.x = _loc2_.x + _loc2_.width * _loc3_.offsetXPercent;
         _loc4_.y = _loc2_.y + _loc2_.height * _loc3_.offsetYPercent;
      }
   }
}

