package game.systems.entity
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.character.part.PartLayer;
   import game.nodes.entity.PartLayerNode;
   import game.util.DataUtils;
   
   public class PartLayerSystem extends ListIteratingSystem
   {
      
      public function PartLayerSystem()
      {
         super(PartLayerNode,updateNode);
         super._defaultPriority = 81;
      }
      
      private function updateNode(param1:PartLayerNode, param2:Number) : void
      {
         var _loc5_:PartLayer = null;
         var _loc6_:Display = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Entity = null;
         var _loc3_:DisplayObjectContainer = null;
         if(param1.partLayer.invalidate)
         {
            _loc5_ = param1.partLayer;
            _loc6_ = param1.display;
            _loc4_ = getDisplayLayer(_loc6_);
            _loc7_ = _loc5_.layer;
            if(DataUtils.validString(_loc5_.insertPartTarget))
            {
               _loc8_ = param1.rig.getPart(_loc5_.insertPartTarget);
               _loc7_ = getDisplayLayer(_loc8_.get(Display));
               if(_loc5_.isAbove)
               {
                  _loc7_++;
               }
               else
               {
                  _loc7_--;
               }
               _loc5_.layer = _loc7_;
               _loc5_.clearInsert();
            }
            if(_loc4_ != _loc7_)
            {
               _loc3_ = _loc6_.displayObject.parent;
               if(_loc7_ < 0)
               {
                  _loc7_ = 0;
               }
               else if(_loc7_ > _loc3_.numChildren)
               {
                  _loc7_ = _loc3_.numChildren;
               }
               _loc3_.setChildIndex(_loc6_.displayObject,_loc7_);
            }
            _loc5_.layer = _loc7_;
            _loc5_.invalidate = false;
         }
      }
      
      private function getDisplayLayer(param1:Display) : int
      {
         return param1.displayObject.parent.getChildIndex(param1.displayObject);
      }
   }
}

