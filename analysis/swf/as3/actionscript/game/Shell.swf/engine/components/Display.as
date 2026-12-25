package engine.components
{
   import ash.core.Component;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.data.display.BitmapWrapper;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   
   public class Display extends Component
   {
      
      public var container:DisplayObjectContainer;
      
      public var displayObject:* = null;
      
      public var invalidate:Boolean = false;
      
      public var syncedWithSpatial:Boolean = false;
      
      public var isStatic:Boolean = false;
      
      public var visible:Boolean = true;
      
      public var alpha:Number = 1;
      
      public var needsCaching:Boolean = false;
      
      private var _bitmapDatas:Vector.<BitmapData>;
      
      public var interactive:Boolean = false;
      
      public var bitmapWrapper:BitmapWrapper;
      
      public function Display(param1:* = null, param2:DisplayObjectContainer = null, param3:Boolean = true)
      {
         super();
         this.displayObject = param1;
         if(param2)
         {
            setContainer(param2);
         }
         this.visible = param3;
      }
      
      override public function destroy() : void
      {
         disposeBitmaps();
      }
      
      public function empty() : void
      {
         disposeBitmaps();
         DisplayUtils.removeAllChildren(displayObject);
         invalidate = true;
      }
      
      public function clearReference() : void
      {
         displayObject = null;
         this.container = null;
      }
      
      public function get isCached() : Boolean
      {
         return displayObject.cacheAsBitmap;
      }
      
      public function convertToBitmaps(param1:Number = 1) : void
      {
         if(displayObject)
         {
            if(_bitmapDatas == null)
            {
               _bitmapDatas = new Vector.<BitmapData>();
            }
            else
            {
               disposeNestedBitmaps();
            }
            BitmapUtils.convertContainer(displayObject,param1,this._bitmapDatas);
         }
      }
      
      public function disposeBitmaps() : void
      {
         disposeNestedBitmaps();
         if(bitmapWrapper)
         {
            bitmapWrapper.destroy();
         }
      }
      
      private function disposeNestedBitmaps() : void
      {
         var _loc1_:int = 0;
         if(_bitmapDatas)
         {
            _loc1_ = 0;
            while(_loc1_ < _bitmapDatas.length)
            {
               _bitmapDatas[_loc1_].dispose();
               _loc1_++;
            }
         }
      }
      
      public function moveToBack() : void
      {
         if(displayObject)
         {
            if(container)
            {
               container.setChildIndex(displayObject,0);
            }
            else
            {
               displayObject.parent.setChildIndex(displayObject,0);
            }
         }
      }
      
      public function setIndex(param1:int) : void
      {
         if(displayObject)
         {
            if(container)
            {
               container.setChildIndex(displayObject,param1);
            }
            else
            {
               displayObject.parent.setChildIndex(displayObject,param1);
            }
         }
      }
      
      public function getIndex() : Number
      {
         if(displayObject)
         {
            if(container)
            {
               return container.getChildIndex(displayObject);
            }
            return displayObject.parent.getChildIndex(displayObject);
         }
         return NaN;
      }
      
      public function moveToFront() : void
      {
         if(displayObject)
         {
            if(container)
            {
               container.setChildIndex(displayObject,container.numChildren - 1);
            }
            else
            {
               displayObject.parent.setChildIndex(displayObject,displayObject.parent.numChildren - 1);
            }
         }
      }
      
      public function refresh(param1:DisplayObject = null, param2:DisplayObjectContainer = null) : void
      {
         if(param1 != null)
         {
            this.displayObject = param1;
         }
         if(param2 != null)
         {
            setContainer(param2);
         }
      }
      
      public function setContainer(param1:DisplayObjectContainer = null, param2:int = -1) : void
      {
         if(param1 != null)
         {
            this.container = param1;
            if(displayObject != null)
            {
               if(displayObject.parent != param1)
               {
                  if(param2 > -1)
                  {
                     this.container.addChildAt(displayObject,param2);
                  }
                  else
                  {
                     this.container.addChild(displayObject);
                  }
               }
            }
         }
         else if(displayObject.parent)
         {
            this.container = displayObject.parent;
            if(param2 > -1)
            {
               this.container.setChildIndex(displayObject,param2);
            }
         }
      }
      
      public function isUnderPointer() : Boolean
      {
         var _loc1_:Rectangle = displayObject.getRect(displayObject);
         return _loc1_.contains(displayObject.mouseX,displayObject.mouseY);
      }
      
      public function swapDisplayObject(param1:DisplayObjectContainer) : void
      {
         var _loc2_:int = container.getChildIndex(this.displayObject);
         container.removeChildAt(_loc2_);
         if(_loc2_ < container.numChildren)
         {
            container.addChildAt(param1,_loc2_);
         }
         else
         {
            container.addChild(param1);
         }
         this.displayObject = param1;
         this.invalidate = true;
      }
      
      public function wrapDisplayObject() : Sprite
      {
         var _loc1_:int = container.getChildIndex(this.displayObject);
         container.removeChildAt(_loc1_);
         var _loc2_:Sprite = new Sprite();
         _loc2_.addChild(DisplayObjectContainer(this.displayObject));
         if(_loc1_ < container.numChildren)
         {
            container.addChildAt(_loc2_,_loc1_);
         }
         else
         {
            container.addChild(_loc2_);
         }
         this.container = _loc2_;
         return _loc2_;
      }
      
      public function disableMouse() : void
      {
         displayObject.mouseEnabled = false;
         displayObject.mouseChildren = false;
      }
      
      public function enableMouse() : void
      {
         displayObject.mouseEnabled = true;
         displayObject.mouseChildren = true;
      }
   }
}

