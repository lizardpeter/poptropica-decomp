package game.systems.ui
{
   import ash.core.Entity;
   import engine.components.OwningGroup;
   import game.components.entity.Sleep;
   import game.components.ui.GridControlScrollable;
   import game.components.ui.GridSlot;
   import game.components.ui.Ratio;
   import game.components.ui.ScrollBox;
   import game.data.ui.RectSlot;
   import game.managers.EntityPool;
   import game.nodes.ui.GridControlScrollNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class GridScrollingSystem extends GameSystem
   {
      
      public function GridScrollingSystem()
      {
         super(GridControlScrollNode,updateNode);
         super._defaultPriority = 7;
      }
      
      private function updateNode(param1:GridControlScrollNode, param2:Number) : void
      {
         var _loc6_:EntityPool = null;
         var _loc4_:Entity = null;
         var _loc3_:GridSlot = null;
         var _loc9_:Vector.<Entity> = undefined;
         var _loc8_:uint = 0;
         var _loc10_:Ratio = null;
         var _loc7_:ScrollBox = null;
         var _loc5_:GridControlScrollable = param1.grid;
         if(_loc5_.resetSlots)
         {
            _loc5_.resetSlots = false;
            if(param1.entityPool)
            {
               _loc6_ = param1.entityPool.pool;
               _loc9_ = _loc6_.getPool("inactive");
               if(_loc9_ == null)
               {
                  return;
               }
               _loc8_ = 0;
               _loc8_ = 0;
               while(_loc8_ < _loc9_.length)
               {
                  _loc4_ = _loc9_[_loc8_];
                  _loc3_ = _loc4_.get(GridSlot);
                  _loc3_.deactivate = true;
                  _loc3_.resize = true;
                  _loc3_.invalidate = true;
                  _loc8_++;
               }
               do
               {
                  _loc4_ = _loc6_.transfer("active","inactive");
                  if(_loc4_ != null)
                  {
                     _loc3_ = _loc4_.get(GridSlot);
                     _loc3_.deactivate = true;
                     _loc3_.resize = true;
                     _loc3_.invalidate = true;
                  }
               }
               while(_loc4_ != null);
            }
         }
         if(!_loc5_.lock || _loc5_.refreshPositions)
         {
            _loc10_ = param1.ratio;
            _loc7_ = param1.scrollBox;
            if(_loc7_)
            {
               if(_loc7_.velocity != 0)
               {
                  _loc10_.decimal += Utils.toDecimal(_loc7_.velocity,0,_loc5_.totalLength);
               }
            }
            if(_loc10_.decimal != _loc5_.currentPercent)
            {
               _loc5_.delta = (_loc5_.currentPercent - _loc10_.decimal) * _loc5_.totalLength;
               _loc5_.shiftSlots(_loc5_.delta);
               _loc5_.currentPercent = _loc10_.decimal;
               if(param1.entityPool)
               {
                  updateSlots(param1,param1.entityPool.pool);
               }
               _loc5_.refreshPositions = false;
               _loc5_.didScroll.dispatch();
            }
            else if(_loc5_.refreshPositions)
            {
               _loc5_.currentPercent = _loc10_.decimal;
               if(param1.entityPool)
               {
                  updateSlots(param1,param1.entityPool.pool);
               }
               _loc5_.refreshPositions = false;
               _loc5_.didScroll.dispatch();
            }
         }
      }
      
      private function updateSlots(param1:GridControlScrollNode, param2:EntityPool) : void
      {
         var _loc10_:Entity = null;
         var _loc9_:GridSlot = null;
         var _loc5_:int = 0;
         var _loc13_:* = null;
         var _loc8_:Boolean = false;
         var _loc12_:RectSlot = null;
         var _loc14_:OwningGroup = null;
         var _loc11_:GridControlScrollable = param1.grid;
         var _loc3_:Vector.<RectSlot> = _loc11_.visibleSlots;
         var _loc4_:Vector.<Entity> = param2.getPool("active");
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(_loc4_ != null)
         {
            _loc6_ = _loc4_.length - 1;
            while(_loc6_ > -1)
            {
               _loc8_ = false;
               _loc10_ = _loc4_[_loc6_];
               _loc9_ = _loc10_.get(GridSlot);
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  if(_loc3_[_loc7_].index == _loc9_.index)
                  {
                     _loc9_.reposition = true;
                     _loc9_.invalidate = true;
                     _loc3_.splice(_loc7_,1);
                     _loc8_ = true;
                     break;
                  }
                  _loc7_++;
               }
               if(!_loc8_)
               {
                  _loc9_.deactivate = true;
                  _loc9_.invalidate = true;
                  param2.transfer("active","inactive",_loc10_);
               }
               _loc6_--;
            }
         }
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc10_ = param2.request("inactive");
            if(!_loc10_)
            {
               trace("Error :: GridScrollingSystem :: updateSlots : no more available GridSlots");
               return;
            }
            param2.release(_loc10_,"active");
            _loc9_ = _loc10_.get(GridSlot);
            _loc12_ = _loc3_[_loc6_];
            _loc9_.slotRect = _loc12_.rect;
            _loc9_.index = _loc12_.index;
            _loc9_.activate = true;
            _loc9_.invalidate = true;
            _loc14_ = _loc10_.get(OwningGroup);
            if(_loc14_)
            {
               _loc14_.group.unpause();
            }
            Sleep(_loc10_.get(Sleep)).sleeping = false;
            _loc10_.sleeping = false;
            _loc6_++;
         }
      }
   }
}

