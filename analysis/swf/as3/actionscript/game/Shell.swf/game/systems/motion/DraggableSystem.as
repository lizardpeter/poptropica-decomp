package game.systems.motion
{
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import game.components.motion.Draggable;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.DraggableNode;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   
   public class DraggableSystem extends GameSystem
   {
      
      public function DraggableSystem()
      {
         super(DraggableNode,updateNode,nodeAdded,nodeRemoved);
         this.fixedTimestep = FixedTimestep.MOTION_TIME;
         this.linkedUpdate = "motion";
         this._defaultPriority = 10;
      }
      
      private function updateNode(param1:DraggableNode, param2:Number) : void
      {
         var _loc6_:Point = null;
         var _loc3_:Draggable = param1.draggable;
         var _loc5_:Spatial = param1.spatial;
         var _loc4_:DisplayObject = param1.display.displayObject;
         if(!_loc3_.disable)
         {
            if(_loc3_._invalidate)
            {
               _loc3_._invalidate = false;
               if(_loc3_._active)
               {
                  _loc6_ = DisplayUtils.mouseXY(_loc4_);
                  if(!_loc3_.forceOffset)
                  {
                     if(isNaN(_loc3_.offsetX))
                     {
                        _loc3_.offsetX = _loc6_.x;
                     }
                     if(isNaN(_loc3_.offsetY))
                     {
                        _loc3_.offsetY = _loc6_.y;
                     }
                  }
                  if(_loc3_.forward)
                  {
                     DisplayUtils.moveToTop(_loc4_);
                  }
                  drag(param1);
                  _loc3_.drag.dispatch(param1.entity);
               }
               else
               {
                  if(!_loc3_.forceOffset)
                  {
                     _loc3_.offsetX = NaN;
                     _loc3_.offsetY = NaN;
                  }
                  _loc3_.drop.dispatch(param1.entity);
               }
            }
            else if(_loc3_._active)
            {
               drag(param1);
               _loc3_.dragging.dispatch(param1.entity);
            }
         }
      }
      
      private function drag(param1:DraggableNode) : void
      {
         var _loc2_:Draggable = param1.draggable;
         var _loc4_:Spatial = param1.spatial;
         var _loc3_:DisplayObject = param1.display.displayObject;
         switch(_loc2_.axis)
         {
            case "x":
               _loc4_.x = _loc3_.parent.mouseX + _loc2_.offsetX;
               break;
            case "y":
               _loc4_.y = _loc3_.parent.mouseY + _loc2_.offsetY;
               break;
            default:
               _loc4_.x = _loc3_.parent.mouseX + _loc2_.offsetX;
               _loc4_.y = _loc3_.parent.mouseY + _loc2_.offsetY;
         }
      }
      
      private function nodeAdded(param1:DraggableNode) : void
      {
         param1.interaction.down.add(param1.draggable.onDrag);
         param1.interaction.up.add(param1.draggable.onDrop);
         param1.interaction.releaseOutside.add(param1.draggable.onDrop);
      }
      
      private function nodeRemoved(param1:DraggableNode) : void
      {
         param1.interaction.down.remove(param1.draggable.onDrag);
         param1.interaction.up.remove(param1.draggable.onDrop);
         param1.interaction.releaseOutside.remove(param1.draggable.onDrop);
      }
   }
}

