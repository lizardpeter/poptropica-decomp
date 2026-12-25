package game.util
{
   import fl.motion.Color;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.ColorTransform;
   
   public class ColorUtil
   {
      
      public function ColorUtil()
      {
         super();
      }
      
      public static function get anyColor() : uint
      {
         var _loc1_:uint = Utils.randInRange(32,255) as uint;
         var _loc2_:uint = Utils.randInRange(32,255) as uint;
         var _loc3_:uint = Utils.randInRange(32,255) as uint;
         return _loc1_ << 16 | _loc2_ << 8 | _loc3_;
      }
      
      public static function clampToColors(param1:BitmapData, param2:Vector.<Vector.<uint>>) : void
      {
         var _loc3_:uint = 0;
         var _loc6_:Vector.<uint> = undefined;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < param1.width)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.height)
            {
               _loc3_ = param1.getPixel(_loc4_,_loc5_);
               if(_loc3_ != 0)
               {
                  _loc6_ = getClosestColor(ColorUtil.hexToRgb(_loc3_),param2);
                  param1.setPixel32(_loc4_,_loc5_,4278190080 + ColorUtil.rgbToHex(_loc6_[0],_loc6_[1],_loc6_[2]));
                  _loc7_ = ColorUtil.rgbToHex(_loc6_[0],_loc6_[1],_loc6_[2]) - _loc3_;
               }
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      public static function getClosestColor(param1:Vector.<uint>, param2:Vector.<Vector.<uint>>) : Vector.<uint>
      {
         var _loc3_:Vector.<uint> = undefined;
         var _loc4_:int = 0;
         var _loc6_:uint = 0;
         var _loc5_:int = 766;
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc4_ = Math.abs(param1[0] - param2[_loc6_][0]) + Math.abs(param1[1] - param2[_loc6_][1]) + Math.abs(param1[2] - param2[_loc6_][2]);
            if(_loc4_ < _loc5_)
            {
               _loc5_ = _loc4_;
               _loc3_ = param2[_loc6_];
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function getRGBColorDifference(param1:Vector.<uint>, param2:Vector.<uint>) : uint
      {
         return Math.abs(param1[0] - param2[0]) + Math.abs(param1[1] - param2[1]) + Math.abs(param1[2] - param2[2]);
      }
      
      public static function colorize(param1:DisplayObject, param2:Number) : void
      {
         var _loc3_:ColorTransform = param1.transform.colorTransform;
         _loc3_.color = param2;
         param1.transform.colorTransform = _loc3_;
      }
      
      public static function tint(param1:DisplayObjectContainer, param2:Number, param3:int) : void
      {
         var _loc4_:Color = new Color();
         _loc4_.setTint(param2,param3 / 100);
         param1.transform.colorTransform = _loc4_;
      }
      
      public static function brightenColor(param1:Number, param2:Number) : Number
      {
         if(isNaN(param2))
         {
            param2 = 0;
         }
         if(param2 > 100)
         {
            param2 = 100;
         }
         if(param2 < 0)
         {
            param2 = 0;
         }
         var _loc3_:Number = param2 / 100;
         var _loc4_:Vector.<uint> = hexToRgb(param1);
         _loc4_[0] += (255 - _loc4_[0]) * _loc3_;
         _loc4_[1] += (255 - _loc4_[1]) * _loc3_;
         _loc4_[2] += (255 - _loc4_[2]) * _loc3_;
         return rgbToHex(Math.round(_loc4_[0]),Math.round(_loc4_[2]),Math.round(_loc4_[1]));
      }
      
      public static function darkenColor(param1:Number, param2:Number) : Number
      {
         if(isNaN(param2))
         {
            param2 = 0;
         }
         if(param2 > 1)
         {
            param2 = 1;
         }
         if(param2 < 0)
         {
            param2 = 0;
         }
         var _loc3_:Number = 1 - param2;
         var _loc4_:Vector.<uint> = hexToRgb(param1);
         _loc4_[0] *= _loc3_;
         _loc4_[1] *= _loc3_;
         _loc4_[2] *= _loc3_;
         return rgbToHex(Math.round(_loc4_[0]),Math.round(_loc4_[1]),Math.round(_loc4_[2]));
      }
      
      public static function rgbVectorToHex(param1:Vector.<uint>) : uint
      {
         return param1[0] << 16 | param1[1] << 8 | param1[2];
      }
      
      public static function rgbToHex(param1:uint, param2:uint, param3:uint) : uint
      {
         return param1 << 16 | param2 << 8 | param3;
      }
      
      public static function hexToRgb(param1:uint) : Vector.<uint>
      {
         return new <uint>[param1 >> 16 & 0xFF,param1 >> 8 & 0xFF,param1 & 0xFF];
      }
      
      public static function brightness(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         var _loc3_:Vector.<uint> = hexToRgb(param1);
         if(_loc3_[0] > _loc2_)
         {
            _loc2_ = _loc3_[0];
         }
         if(_loc3_[1] > _loc2_)
         {
            _loc2_ = _loc3_[1];
         }
         if(_loc3_[2] > _loc2_)
         {
            _loc2_ = _loc3_[2];
         }
         return uint(_loc2_ / 255);
      }
      
      public static function tintMatrixFilter(param1:uint, param2:Number) : ColorMatrixFilter
      {
         var _loc6_:Vector.<uint> = ColorUtil.hexToRgb(param1);
         var _loc3_:Number = _loc6_[0] / 255;
         var _loc5_:Number = _loc6_[1] / 255;
         var _loc4_:Number = _loc6_[2] / 255;
         var _loc7_:Array = [];
         _loc7_ = _loc7_.concat([_loc3_ * param2,0,0,0,0]);
         _loc7_ = _loc7_.concat([0,_loc5_ * param2,0,0,0]);
         _loc7_ = _loc7_.concat([0,0,_loc4_ * param2,0,0]);
         _loc7_ = _loc7_.concat([0,0,0,1,0]);
         return new ColorMatrixFilter(_loc7_);
      }
      
      public static function grayScaleMatrixFilter(param1:Number) : ColorMatrixFilter
      {
         var _loc2_:Array = [];
         _loc2_ = _loc2_.concat([param1,param1,param1,0,0]);
         _loc2_ = _loc2_.concat([param1,param1,param1,0,0]);
         _loc2_ = _loc2_.concat([param1,param1,param1,0,0]);
         _loc2_ = _loc2_.concat([0,0,0,1,0]);
         return new ColorMatrixFilter(_loc2_);
      }
      
      public static function getAlpha(param1:uint) : uint
      {
         return param1 >> 24 & 0xFF;
      }
      
      public static function getRed(param1:uint) : uint
      {
         return param1 >> 16 & 0xFF;
      }
      
      public static function getGreen(param1:uint) : uint
      {
         return param1 >> 8 & 0xFF;
      }
      
      public static function getBlue(param1:uint) : uint
      {
         return param1 & 0xFF;
      }
   }
}

