package game.util
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.DisplayGroup;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.data.display.BitmapWrapper;
   
   public class DisplayUtils
   {
      
      public function DisplayUtils()
      {
         super();
      }
      
      public static function destroyDisplayObject(param1:DisplayObject) : void
      {
         var _loc3_:Bitmap = null;
         var _loc2_:DisplayObjectContainer = null;
         if(!param1)
         {
            return;
         }
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
         if(param1 is Bitmap)
         {
            _loc3_ = param1 as Bitmap;
            if(_loc3_.bitmapData)
            {
               _loc3_.bitmapData.dispose();
               _loc3_.bitmapData = null;
            }
         }
         else if(param1 is DisplayObjectContainer)
         {
            _loc2_ = param1 as DisplayObjectContainer;
            if(_loc2_ is MovieClip)
            {
               MovieClip(_loc2_).gotoAndStop(1);
            }
            while(_loc2_.numChildren > 0)
            {
               DisplayUtils.destroyDisplayObject(_loc2_.getChildAt(0));
            }
         }
      }
      
      public static function hasInstances(param1:DisplayObjectContainer) : Boolean
      {
         var _loc4_:DisplayObject = null;
         var _loc2_:int = param1.numChildren;
         var _loc3_:int = 0;
         _loc3_;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = DisplayObjectContainer(param1).getChildAt(_loc3_);
            if(_loc4_.name.indexOf("instance") < 0)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public static function removeAllChildren(param1:DisplayObjectContainer) : void
      {
         while(param1.numChildren > 0)
         {
            param1.removeChildAt(0);
         }
      }
      
      public static function swap(param1:DisplayObject, param2:DisplayObject) : DisplayObject
      {
         var _loc5_:int = 0;
         var _loc6_:MovieClip = null;
         var _loc4_:Sprite = null;
         var _loc3_:DisplayObjectContainer = param2.parent;
         if(_loc3_)
         {
            _loc5_ = _loc3_.getChildIndex(param2);
            _loc3_.removeChildAt(_loc5_);
            try
            {
               param1.name = param2.name;
            }
            catch(error:Error)
            {
               _loc6_ = param1 as MovieClip;
               if(_loc6_.totalFrames == 1)
               {
                  _loc4_ = new Sprite();
                  while(_loc6_.numChildren)
                  {
                     _loc4_.addChild(_loc6_.removeChildAt(0));
                  }
                  param1 = _loc4_;
                  param1.name = param2.name;
               }
            }
            if(_loc5_ != _loc3_.numChildren)
            {
               _loc3_.addChildAt(param1,_loc5_);
            }
            else
            {
               _loc3_.addChild(param1);
            }
            if(_loc3_ is MovieClip)
            {
               _loc3_[param2.name] = param1;
            }
            return param1;
         }
         return null;
      }
      
      public static function wrap(param1:DisplayObject) : DisplayObject
      {
         var _loc3_:int = 0;
         var _loc2_:DisplayObjectContainer = param1.parent;
         var _loc4_:Sprite = new Sprite();
         if(_loc2_)
         {
            _loc3_ = _loc2_.getChildIndex(param1);
            _loc2_.removeChildAt(_loc3_);
            _loc4_.addChild(param1);
            if(_loc3_ != _loc2_.numChildren)
            {
               _loc2_.addChildAt(_loc4_,_loc3_);
            }
            else
            {
               _loc2_.addChild(_loc4_);
            }
            return _loc4_;
         }
         _loc4_.addChild(param1);
         return _loc4_;
      }
      
      public static function swapChildren(param1:DisplayObjectContainer, param2:DisplayObjectContainer) : void
      {
         var _loc4_:uint = 0;
         DisplayUtils.removeAllChildren(param1);
         var _loc3_:int = param2.numChildren;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            try
            {
               param1.addChild(param2.getChildAt(0));
            }
            catch(error:Error)
            {
               trace("Error :: Utils :: swapChildren :: " + Loader(param2).contentLoaderInfo.url + " is likely AVM1 content (AS1 or AS2), needs to be published as AVM2 (AS3) content");
            }
            _loc4_++;
         }
      }
      
      public static function moveToTop(param1:DisplayObject) : void
      {
         if(param1.parent)
         {
            param1.parent.addChild(param1);
         }
      }
      
      public static function moveToBack(param1:DisplayObject) : void
      {
         if(param1.parent)
         {
            param1.parent.addChildAt(param1,0);
         }
      }
      
      public static function moveToOverUnder(param1:DisplayObject, param2:DisplayObject, param3:Boolean = true) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1.parent == param2.parent)
         {
            _loc4_ = param2.parent.getChildIndex(param1);
            _loc5_ = param2.parent.getChildIndex(param2);
            if(param3)
            {
               if(_loc4_ > _loc5_)
               {
                  param1.parent.setChildIndex(param1,_loc5_ + 1);
               }
               else
               {
                  param1.parent.setChildIndex(param1,_loc5_);
               }
            }
            else if(_loc4_ > _loc5_)
            {
               param1.parent.setChildIndex(param1,_loc5_);
            }
            else
            {
               param1.parent.setChildIndex(param1,_loc5_ - 1);
            }
         }
      }
      
      public static function convertToBitmapSprite(param1:DisplayObject, param2:Rectangle = null, param3:Number = NaN, param4:Boolean = true, param5:DisplayObjectContainer = null) : BitmapWrapper
      {
         if(isNaN(param3))
         {
            param3 = PerformanceUtils.defaultBitmapQuality;
         }
         var _loc6_:Sprite = BitmapUtils.createBitmapSprite(param1,param3,param2);
         if(!param5)
         {
            param5 = param1.parent;
         }
         if(param5 is Loader)
         {
            param5 = null;
         }
         if(param5)
         {
            if(param4)
            {
               DisplayUtils.swap(_loc6_,param1);
            }
            else
            {
               param5.addChild(_loc6_);
            }
         }
         var _loc7_:BitmapWrapper = new BitmapWrapper();
         _loc7_.sprite = _loc6_;
         _loc7_.bitmap = _loc6_.getChildAt(0) as Bitmap;
         _loc7_.data = _loc7_.bitmap.bitmapData;
         _loc7_.source = param1;
         return _loc7_;
      }
      
      public static function convertToBitmap(param1:DisplayObject, param2:Boolean = true, param3:Number = 0, param4:DisplayObjectContainer = null, param5:Rectangle = null, param6:Boolean = true, param7:Number = 1) : BitmapWrapper
      {
         var _loc8_:Bitmap = BitmapUtils.createBitmap(param1,param7);
         if(!param4)
         {
            param4 = param1.parent;
         }
         if(param4 is Loader)
         {
            param4 = null;
         }
         if(param4)
         {
            if(param6)
            {
               DisplayUtils.swap(_loc8_,param1);
            }
            else
            {
               param4.addChild(_loc8_);
            }
         }
         var _loc9_:BitmapWrapper = new BitmapWrapper();
         _loc9_.bitmap = _loc8_;
         _loc9_.data = _loc8_.bitmapData;
         _loc9_.source = param1;
         return _loc9_;
      }
      
      public static function bitmapDisplayComponent(param1:Entity, param2:Boolean = true, param3:Number = NaN, param4:Boolean = true, param5:Number = 0) : void
      {
         var _loc8_:Sprite = null;
         var _loc7_:Bitmap = null;
         if(isNaN(param3))
         {
            param3 = PerformanceUtils.defaultBitmapQuality;
         }
         var _loc6_:Display = param1.get(Display);
         if(_loc6_ && _loc6_.displayObject != null)
         {
            if(param2)
            {
               _loc8_ = BitmapUtils.createBitmapSprite(_loc6_.displayObject,param3,null,param4,param5);
               swap(_loc8_,_loc6_.displayObject);
               _loc6_.displayObject = _loc8_;
            }
            else
            {
               _loc7_ = BitmapUtils.createBitmap(_loc6_.displayObject,param3,null,param4,param5);
               swap(_loc7_,_loc6_.displayObject);
               _loc6_.displayObject = _loc7_;
            }
         }
      }
      
      public static function convertToTiledBitmap(param1:DisplayObject, param2:Number, param3:Number, param4:Number = NaN, param5:Number = 0, param6:Rectangle = null, param7:Boolean = true, param8:Number = 0) : BitmapWrapper
      {
         var _loc11_:int = 0;
         var _loc13_:Bitmap = null;
         if(isNaN(param4))
         {
            param4 = PerformanceUtils.defaultBitmapQuality;
         }
         var _loc10_:Rectangle = param1.getBounds(param1);
         if(param6)
         {
            if(_loc10_.left < param6.left)
            {
               _loc10_.left = param6.left;
            }
            if(_loc10_.top < param6.top)
            {
               _loc10_.top = param6.top;
            }
            if(_loc10_.right > param6.right)
            {
               _loc10_.right = param6.right;
            }
            if(_loc10_.bottom > param6.bottom)
            {
               _loc10_.bottom = param6.bottom;
            }
         }
         var _loc9_:Array = [];
         var _loc14_:Sprite = BitmapUtils.createBitmapSpriteTiled(param1,param2,param3,param4,_loc10_,param7,param8,param5);
         _loc11_ = _loc14_.numChildren - 1;
         while(_loc11_ >= 0)
         {
            _loc13_ = _loc14_.getChildAt(_loc11_) as Bitmap;
            _loc9_.push(_loc13_.bitmapData);
            _loc11_--;
         }
         var _loc12_:BitmapWrapper = new BitmapWrapper();
         _loc12_.tileData = _loc9_;
         _loc12_.sprite = _loc14_;
         return _loc12_;
      }
      
      public static function getBounds(param1:DisplayObject, param2:String) : Rectangle
      {
         var _loc3_:Rectangle = new Rectangle();
         switch(param2)
         {
            case "bottomLeft":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = _loc3_.width;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = 0;
               _loc3_.bottomRight.y = _loc3_.bottom = 0;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = -_loc3_.height;
               break;
            case "bottomRight":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = 0;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = -_loc3_.width;
               _loc3_.bottomRight.y = _loc3_.bottom = 0;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = -_loc3_.height;
               break;
            case "bottomCenter":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = _loc3_.width / 2;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = -_loc3_.right;
               _loc3_.bottomRight.y = _loc3_.bottom = 0;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = -_loc3_.height;
               break;
            case "topLeft":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = _loc3_.width;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = 0;
               _loc3_.bottomRight.y = _loc3_.bottom = _loc3_.height;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = 0;
               break;
            case "topRight":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = 0;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = -_loc3_.width;
               _loc3_.bottomRight.y = _loc3_.bottom = _loc3_.height;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = 0;
               break;
            case "topCenter":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = _loc3_.width / 2;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = -_loc3_.right;
               _loc3_.bottomRight.y = _loc3_.bottom = _loc3_.height;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = 0;
               break;
            case "center":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = _loc3_.width / 2;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = -_loc3_.right;
               _loc3_.bottomRight.y = _loc3_.bottom = _loc3_.height / 2;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = -_loc3_.bottom;
               break;
            case "leftCenter":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = _loc3_.width;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = 0;
               _loc3_.bottomRight.y = _loc3_.bottom = _loc3_.height / 2;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = -_loc3_.bottom;
               break;
            case "rightCenter":
               _loc3_.size.x = _loc3_.width = param1.width;
               _loc3_.size.y = _loc3_.height = param1.height;
               _loc3_.bottomRight.x = _loc3_.right = 0;
               _loc3_.topLeft.x = _loc3_.x = _loc3_.left = -_loc3_.width;
               _loc3_.bottomRight.y = _loc3_.bottom = _loc3_.height / 2;
               _loc3_.topLeft.y = _loc3_.y = _loc3_.top = -_loc3_.bottom;
         }
         return _loc3_;
      }
      
      public static function customBounceTransition(param1:*, param2:*, param3:Number = 1.5, param4:Number = 0.45, param5:Number = 1, param6:String = null, param7:Function = null) : void
      {
         var _loc11_:Array = [param3 * param5,0.9 * param5,1.05 * param5,param5];
         var _loc8_:Number = 0.45;
         var _loc10_:Number = 1;
         var _loc12_:Number = 0.15;
         var _loc9_:Number = 0.1;
         if(_loc8_ != param4)
         {
            _loc10_ = param4 / _loc8_;
            _loc12_ *= _loc10_;
            _loc9_ *= _loc10_;
         }
         if(param6 == "x")
         {
            param1.to(param2,_loc12_,{
               "delay":0,
               "scaleX":_loc11_[0],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc9_,{
               "delay":_loc12_,
               "scaleX":_loc11_[1],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc12_ + _loc9_,{
               "scaleX":_loc11_[2],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc12_ + _loc9_ * 2,{
               "scaleX":_loc11_[3],
               "ease":Linear.easeNone,
               "onComplete":param7
            });
         }
         else if(param6 == "y")
         {
            param1.to(param2,_loc12_,{
               "delay":0,
               "scaleY":_loc11_[0],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc9_,{
               "delay":_loc12_,
               "scaleY":_loc11_[1],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc12_ + _loc9_,{
               "scaleY":_loc11_[2],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc12_ + _loc9_ * 2,{
               "scaleY":_loc11_[3],
               "ease":Linear.easeNone,
               "onComplete":param7
            });
         }
         else
         {
            param1.to(param2,_loc12_,{
               "delay":0,
               "scaleX":_loc11_[0],
               "scaleY":_loc11_[0],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc9_,{
               "delay":_loc12_,
               "scaleX":_loc11_[1],
               "scaleY":_loc11_[1],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc12_ + _loc9_,{
               "scaleX":_loc11_[2],
               "scaleY":_loc11_[2],
               "ease":Linear.easeNone
            });
            param1.to(param2,_loc12_ + _loc9_ * 2,{
               "scaleX":_loc11_[3],
               "scaleY":_loc11_[3],
               "ease":Linear.easeNone,
               "onComplete":param7
            });
         }
      }
      
      public static function stopAllClips(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:DisplayObject = null;
         if(param1)
         {
            param1.gotoAndStop(1);
            _loc2_ = param1.numChildren - 1;
            while(_loc2_ > -1)
            {
               _loc3_ = param1.getChildAt(_loc2_);
               if(_loc3_ is MovieClip)
               {
                  stopAllClips(param1);
               }
               _loc2_--;
            }
         }
      }
      
      public static function localToLocalPoint(param1:Point, param2:DisplayObject, param3:DisplayObject) : Point
      {
         return param2 == param3 ? param1 : param3.globalToLocal(param2.localToGlobal(param1));
      }
      
      public static function localToLocal(param1:DisplayObject, param2:DisplayObject) : Point
      {
         return param1.parent == param2 ? new Point(param1.x,param1.y) : param2.globalToLocal(param1.localToGlobal(new Point()));
      }
      
      public static function mouseXY(param1:DisplayObject) : Point
      {
         var _loc4_:Number = Math.atan2(param1.mouseY * param1.scaleY,param1.mouseX * param1.scaleX);
         var _loc5_:Number = param1.mouseX * param1.scaleX / Math.cos(_loc4_);
         _loc4_ += GeomUtils.degreeToRadian(param1.rotation);
         var _loc2_:Number = Math.cos(_loc4_) * -_loc5_;
         var _loc3_:Number = Math.sin(_loc4_) * -_loc5_;
         return new Point(_loc2_,_loc3_);
      }
      
      public static function fitDisplayToScreen(param1:DisplayGroup, param2:DisplayObject, param3:Point = null, param4:Boolean = true, param5:Point = null) : Number
      {
         if(param3 == null)
         {
            param3 = new Point(param2.width,param2.height);
         }
         if(param5 == null)
         {
            param5 = new Point(param1.shellApi.viewportWidth,param1.shellApi.viewportHeight);
         }
         var _loc8_:Number = param5.x / param3.x;
         var _loc9_:Number = param5.y / param3.y;
         var _loc10_:Number = Math.min(_loc8_,_loc9_);
         var _loc11_:Point = PointUtils.times(param3,_loc10_);
         param2.scaleX = param2.scaleY = _loc10_;
         var _loc6_:Number = Math.abs(param5.y - _loc11_.y);
         var _loc7_:Number = Math.abs(param5.x - _loc11_.x);
         var _loc12_:MovieClip = new MovieClip();
         if(_loc9_ > _loc8_)
         {
            _loc6_ /= 2;
            if(param4)
            {
               _loc12_.graphics.beginFill(0);
               _loc12_.graphics.drawRect(0,0,param5.x,_loc6_);
               _loc12_.graphics.drawRect(0,_loc11_.y + _loc6_,param5.x,_loc6_);
               _loc12_.graphics.endFill();
            }
            param2.y = _loc6_;
         }
         else
         {
            _loc7_ /= 2;
            if(param4)
            {
               _loc12_.graphics.beginFill(0);
               _loc12_.graphics.drawRect(0,0,_loc7_,param5.y);
               _loc12_.graphics.drawRect(_loc11_.x + _loc7_,0,_loc7_,param5.y);
               _loc12_.graphics.endFill();
            }
            param2.x = _loc7_;
         }
         if(param4)
         {
            EntityUtils.createSpatialEntity(param1,_loc12_,param2.parent).add(new Id("border"));
         }
         return _loc10_;
      }
   }
}

