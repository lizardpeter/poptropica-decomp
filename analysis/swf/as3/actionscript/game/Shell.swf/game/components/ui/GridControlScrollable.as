package game.components.ui
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   import game.data.ui.RectSlot;
   import game.util.GeomUtils;
   import org.osflash.signals.Signal;
   
   public class GridControlScrollable extends Component
   {
      
      public var lock:Boolean = false;
      
      public var isHorizontal:Boolean = true;
      
      public var currentPercent:Number;
      
      public var didScroll:Signal = new Signal();
      
      public var refreshPositions:Boolean = false;
      
      public var resetSlots:Boolean = false;
      
      public var _frameRect:Rectangle;
      
      private var _frameVisibleRect:Rectangle;
      
      private var _frameBuffer:int = 0;
      
      public var maxSlots:int;
      
      public var maxRows:int = 0;
      
      public var maxColumns:int = 0;
      
      private var _totalLength:Number = 0;
      
      private var _rows:int = 0;
      
      private var _columns:int = 0;
      
      public var scrollSpeed:Number;
      
      public var maxScrollSpeed:Number;
      
      public var speed:Number;
      
      public var delta:Number = 0;
      
      public var minDelta:int = 5;
      
      public var jumpToTarget:Boolean = true;
      
      private var _slotBuffer:Number = 0;
      
      private var _slotRect:Rectangle;
      
      private var _adjustedSlotRect:Rectangle;
      
      public var _slots:Vector.<RectSlot> = new Vector.<RectSlot>();
      
      public function GridControlScrollable()
      {
         super();
      }
      
      public function get frameRect() : Rectangle
      {
         return _frameRect;
      }
      
      public function set frameRect(param1:Rectangle) : void
      {
         _frameRect = param1;
         _frameVisibleRect = _frameRect.clone();
         if(_frameBuffer > 0)
         {
            this.frameBuffer = _frameBuffer;
         }
      }
      
      public function get frameVisibleRect() : Rectangle
      {
         return _frameVisibleRect;
      }
      
      public function set frameBuffer(param1:int) : void
      {
         param1 = Math.abs(param1);
         _frameBuffer = param1;
         if(_frameVisibleRect != null)
         {
            if(isHorizontal)
            {
               _frameVisibleRect.x -= _frameBuffer;
               _frameVisibleRect.width += _frameBuffer * 2;
            }
            else
            {
               _frameVisibleRect.y -= _frameBuffer;
               _frameVisibleRect.height += _frameBuffer * 2;
            }
         }
      }
      
      public function get totalLength() : Number
      {
         return _totalLength;
      }
      
      public function get rows() : int
      {
         return _rows;
      }
      
      public function set rows(param1:int) : void
      {
         _rows = maxRows > 0 ? Math.min(param1,maxRows) : param1;
      }
      
      public function get columns() : int
      {
         return _columns;
      }
      
      public function set columns(param1:int) : void
      {
         _columns = maxColumns > 0 ? Math.min(param1,maxColumns) : param1;
      }
      
      public function get slotBuffer() : Number
      {
         return _slotBuffer;
      }
      
      public function set slotBuffer(param1:Number) : void
      {
         _slotBuffer = param1;
         readjustRectangle();
      }
      
      public function get slotRect() : Rectangle
      {
         return _slotRect;
      }
      
      public function set slotRect(param1:Rectangle) : void
      {
         if(_slotRect == null || !_slotRect.equals(param1))
         {
            _slotRect = param1;
            readjustRectangle();
         }
      }
      
      public function get adjustedSlotRect() : Rectangle
      {
         return _adjustedSlotRect;
      }
      
      private function readjustRectangle() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Rectangle = null;
         if(_slotRect)
         {
            _loc2_ = _slotBuffer / 2;
            _loc1_ = _slotRect;
            _loc1_.left += _loc2_;
            _loc1_.right += _loc2_;
            _loc1_.top += _loc2_;
            _loc1_.bottom += _loc2_;
            _adjustedSlotRect = _loc1_;
         }
      }
      
      public function get canScroll() : Boolean
      {
         return _totalLength > 0;
      }
      
      public function get slots() : Vector.<RectSlot>
      {
         return _slots;
      }
      
      public function createSlots(param1:int, param2:Number = NaN, param3:Number = NaN, param4:Rectangle = null) : void
      {
         var _loc5_:int = 0;
         _slots.length = 0;
         _loc5_ = 0;
         while(_loc5_ < param1)
         {
            _slots.push(new RectSlot(_loc5_));
            _loc5_++;
         }
         reconfigSlots(param2,param3,param4);
      }
      
      public function reconfigSlots(param1:Number = NaN, param2:Number = NaN, param3:Rectangle = null) : void
      {
         if(!isNaN(param1))
         {
            _rows = param1;
         }
         if(!isNaN(param2))
         {
            _columns = param2;
         }
         if(param3 != null)
         {
            this.slotRect = param3;
         }
         recalc();
         this.refreshPositions = true;
         this.currentPercent = 0;
         this.resetSlots = true;
      }
      
      private function recalc() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(_slots.length);
         var _loc3_:Vector.<Rectangle> = GeomUtils.getGridRectsCondensed(_loc1_,frameRect,slotRect,_columns,_rows,slotBuffer,isHorizontal);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _slots[_loc2_].rect = _loc3_[_loc2_];
            _loc2_++;
         }
         _totalLength = getGridLength();
         _totalLength -= isHorizontal ? frameRect.width : frameRect.height;
      }
      
      private function getGridLength() : Number
      {
         var _loc1_:Rectangle = null;
         var _loc4_:Number = -1.7976931348623157e+308;
         var _loc3_:Number = 1.7976931348623157e+308;
         var _loc2_:uint = 0;
         if(isHorizontal)
         {
            _loc2_;
            while(_loc2_ < _slots.length)
            {
               _loc1_ = _slots[_loc2_].rect;
               if(_loc1_.left < _loc3_)
               {
                  _loc3_ = _loc1_.left;
               }
               if(_loc1_.right > _loc4_)
               {
                  _loc4_ = _loc1_.right;
               }
               _loc2_++;
            }
         }
         else
         {
            _loc2_;
            while(_loc2_ < _slots.length)
            {
               _loc1_ = _slots[_loc2_].rect;
               if(_loc1_.top < _loc3_)
               {
                  _loc3_ = _loc1_.top;
               }
               if(_loc1_.bottom > _loc4_)
               {
                  _loc4_ = _loc1_.bottom;
               }
               _loc2_++;
            }
         }
         return _loc4_ - _loc3_;
      }
      
      public function shiftSlots(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(param1 != 0)
         {
            _loc2_ = 0;
            if(isHorizontal)
            {
               _loc2_;
               while(_loc2_ < _slots.length)
               {
                  _slots[_loc2_].rect.offset(param1,0);
                  _loc2_++;
               }
            }
            else
            {
               _loc2_;
               while(_loc2_ < _slots.length)
               {
                  _slots[_loc2_].rect.offset(0,param1);
                  _loc2_++;
               }
            }
         }
      }
      
      public function rectIsVisible(param1:Rectangle) : Boolean
      {
         return frameVisibleRect.intersects(param1);
      }
      
      public function get visibleSlots() : Vector.<RectSlot>
      {
         var _loc1_:RectSlot = null;
         var _loc2_:int = 0;
         var _loc3_:Vector.<RectSlot> = new Vector.<RectSlot>();
         _loc2_ = 0;
         while(_loc2_ < _slots.length)
         {
            _loc1_ = _slots[_loc2_];
            if(rectIsVisible(_loc1_.rect))
            {
               _loc3_.push(_loc1_);
            }
            _loc2_++;
         }
         return _loc3_;
      }
   }
}

