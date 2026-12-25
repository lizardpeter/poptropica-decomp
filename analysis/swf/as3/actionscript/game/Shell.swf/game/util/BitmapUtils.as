package game.util
{
   import engine.data.display.SharedBitmap;
   import engine.data.display.SharedBitmapData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class BitmapUtils
   {
      
      public function BitmapUtils()
      {
         super();
      }
      
      public static function createBitmapData(param1:DisplayObject, param2:Number = 1, param3:Rectangle = null, param4:Boolean = true, param5:uint = 0) : SharedBitmapData
      {
         if(!param3)
         {
            param3 = param1.getBounds(param1);
         }
         return BitmapUtils.getBitmapData(param1,param3,new Matrix(),0,0,param2,param4,param5);
      }
      
      public static function createBitmap(param1:DisplayObject, param2:Number = 1, param3:Rectangle = null, param4:Boolean = true, param5:uint = 0, param6:BitmapData = null) : SharedBitmap
      {
         if(!param3)
         {
            param3 = param1.getBounds(param1.parent);
         }
         if(!param6)
         {
            param6 = BitmapUtils.getBitmapData(param1,param3,param1.transform.matrix,param1.x,param1.y,param2,param4,param5);
         }
         return BitmapUtils.getBitmap(param6,param3.x,param3.y,param2);
      }
      
      public static function createBitmapSprite(param1:DisplayObject, param2:Number = 1, param3:Rectangle = null, param4:Boolean = true, param5:uint = 0, param6:BitmapData = null) : Sprite
      {
         if(!param3)
         {
            param3 = param1.getBounds(param1);
         }
         if(!param6)
         {
            param6 = BitmapUtils.getBitmapData(param1,param3,new Matrix(),0,0,param2,param4,param5);
         }
         var _loc7_:Bitmap = BitmapUtils.getBitmap(param6,param3.x,param3.y,param2);
         var _loc8_:Sprite = new Sprite();
         _loc8_.transform = param1.transform;
         _loc8_.mouseEnabled = false;
         _loc8_.addChild(_loc7_);
         return _loc8_;
      }
      
      public static function createBitmapSpriteTiled(param1:DisplayObject, param2:uint, param3:uint, param4:Number = 1, param5:Rectangle = null, param6:Boolean = true, param7:uint = 0, param8:uint = 0) : Sprite
      {
         var _loc17_:uint = 0;
         var _loc16_:uint = 0;
         var _loc9_:SharedBitmapData = null;
         var _loc10_:Rectangle = null;
         var _loc14_:Bitmap = null;
         if(!param5)
         {
            param5 = param1.getBounds(param1);
         }
         var _loc15_:Sprite = new Sprite();
         _loc15_.mouseEnabled = false;
         var _loc18_:Rectangle = new Rectangle(0,0,param2,param3);
         var _loc12_:uint = Math.ceil(param5.width / (param2 - param8));
         var _loc13_:uint = Math.ceil(param5.height / (param3 - param8));
         var _loc11_:Matrix = new Matrix();
         _loc17_ = 0;
         while(_loc17_ < _loc13_)
         {
            _loc18_.y = param5.top + _loc17_ * (param3 - param8);
            _loc18_.bottom > param5.bottom ? (_loc18_.bottom = param5.bottom) : (_loc18_.height = param3);
            _loc16_ = 0;
            while(_loc16_ < _loc12_)
            {
               _loc18_.x = param5.left + _loc16_ * (param2 - param8);
               _loc18_.right > param5.right ? (_loc18_.right = param5.right) : (_loc18_.width = param2);
               _loc11_.setTo(1,0,0,1,0,0);
               _loc9_ = BitmapUtils.getBitmapData(param1,_loc18_,_loc11_,0,0,param4,param6,param7);
               _loc10_ = _loc9_.getColorBoundsRect(4278190080,0,false);
               if(!_loc10_.isEmpty())
               {
                  _loc14_ = BitmapUtils.getBitmap(_loc9_,_loc18_.x,_loc18_.y,param4);
                  _loc15_.addChild(_loc14_);
               }
               else
               {
                  _loc9_.dispose();
               }
               _loc16_++;
            }
            _loc17_++;
         }
         return _loc15_;
      }
      
      private static function getBitmapData(param1:DisplayObject, param2:Rectangle, param3:Matrix, param4:Number, param5:Number, param6:Number = 1, param7:Boolean = true, param8:uint = 0) : SharedBitmapData
      {
         var _loc9_:SharedBitmapData = null;
         param3.tx = param4 - param2.left;
         param3.ty = param5 - param2.top;
         param3.scale(param6,param6);
         var _loc10_:uint = Math.ceil(param2.width * param6);
         var _loc11_:uint = Math.ceil(param2.height * param6);
         try
         {
            _loc9_ = new SharedBitmapData(_loc10_,_loc11_,param7,param8);
            _loc9_.draw(param1,param3);
         }
         catch(error:Error)
         {
            trace("BitmapUtils.getBitmapData() :: Couldn\'t create BitmapData. Dimensions = " + _loc10_ + "x" + _loc11_);
         }
         return _loc9_;
      }
      
      private static function getBitmap(param1:BitmapData, param2:Number, param3:Number, param4:Number = 1) : SharedBitmap
      {
         var _loc5_:SharedBitmap = new SharedBitmap(param1);
         _loc5_.x = param2;
         _loc5_.y = param3;
         _loc5_.scaleX = 1 / param4;
         _loc5_.scaleY = 1 / param4;
         return _loc5_;
      }
      
      public static function getColorFrequencies(param1:BitmapData, param2:Boolean = true) : Array
      {
         var _loc3_:uint = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:uint = 0;
         var _loc8_:uint = 0;
         var _loc10_:Dictionary = new Dictionary();
         _loc5_ = param1.height - 1;
         while(_loc5_ >= 0)
         {
            _loc4_ = param1.width - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = param2 ? param1.getPixel32(_loc4_,_loc5_) : param1.getPixel(_loc4_,_loc5_);
               if(!_loc10_[_loc3_])
               {
                  _loc10_[_loc3_] = 0;
               }
               ++_loc10_[_loc3_];
               _loc4_--;
            }
            _loc5_--;
         }
         var _loc9_:Array = [];
         do
         {
            _loc6_ = 0;
            _loc8_ = 0;
            _loc7_ = 0;
            for(_loc3_ in _loc10_)
            {
               _loc7_++;
               if(_loc10_[_loc3_] > _loc8_)
               {
                  _loc6_ = _loc3_;
                  _loc8_ = uint(_loc10_[_loc3_]);
               }
            }
            if(_loc8_ > 0)
            {
               _loc9_[_loc9_.length] = _loc6_;
               delete _loc10_[_loc6_];
            }
         }
         while(_loc7_ != 0);
         return _loc9_;
      }
      
      public static function equalBitmapData(param1:BitmapData, param2:BitmapData, param3:Boolean = true) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!param1 || !param2)
         {
            if(!param1 && !param2)
            {
               return true;
            }
            return false;
         }
         if(param1.width != param2.width || param1.height != param2.height)
         {
            return false;
         }
         if(param3)
         {
            _loc4_ = param1.width - 1;
            while(_loc4_ >= 0)
            {
               _loc5_ = param1.height - 1;
               while(_loc5_ >= 0)
               {
                  if(param1.getPixel32(_loc4_,_loc5_) != param2.getPixel32(_loc4_,_loc5_))
                  {
                     return false;
                  }
                  _loc5_--;
               }
               _loc4_--;
            }
         }
         else
         {
            _loc4_ = param1.width - 1;
            while(_loc4_ >= 0)
            {
               _loc5_ = param1.height - 1;
               while(_loc5_ >= 0)
               {
                  if(param1.getPixel(_loc4_,_loc5_) != param2.getPixel(_loc4_,_loc5_))
                  {
                     return false;
                  }
                  _loc5_--;
               }
               _loc4_--;
            }
         }
         return true;
      }
      
      public static function convertContainer(param1:DisplayObjectContainer, param2:Number = 1, param3:Vector.<BitmapData> = null) : void
      {
         var _loc5_:int = 0;
         var _loc8_:DisplayObject = null;
         var _loc4_:SharedBitmap = null;
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(param1 is MovieClip)
         {
            _loc7_ = true;
            _loc6_ = MovieClip(param1).totalFrames == 1;
            MovieClip(param1).gotoAndStop(1);
         }
         _loc5_ = param1.numChildren - 1;
         while(_loc5_ >= 0)
         {
            _loc8_ = param1.getChildAt(_loc5_);
            if(_loc8_ is DisplayObjectContainer)
            {
               BitmapUtils.convertContainer(_loc8_ as DisplayObjectContainer,param2,param3);
            }
            else if(_loc6_ && !(_loc8_ is Bitmap))
            {
               _loc4_ = BitmapUtils.createBitmap(_loc8_,param2);
               DisplayUtils.swap(_loc4_,_loc8_);
               if(param3)
               {
                  param3.push(_loc4_.bitmapData);
               }
            }
            _loc5_--;
         }
         if(_loc7_)
         {
            MovieClip(param1).gotoAndPlay(1);
         }
      }
   }
}

