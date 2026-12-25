package game.util
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class Utils
   {
      
      public static const baseTime:Number = 0.016666666666666666;
      
      public static const POSITIVE_CHARGE:int = 1;
      
      public static const NEGATIVE_CHARGE:int = -1;
      
      public function Utils()
      {
         super();
      }
      
      private static function traceObject(param1:*, param2:String = "", param3:String = "") : void
      {
         trace(param3 + param2,param1);
         if(typeof param1 == "object")
         {
            for(var _loc4_ in param1)
            {
               traceObject(param1[_loc4_],_loc4_,param3 + "  ");
            }
         }
      }
      
      public static function toFixed(param1:Number, param2:int = 2) : Number
      {
         return Number(param1.toFixed(param2));
      }
      
      public static function toDecimal(param1:Number, param2:Number, param3:Number) : Number
      {
         return (param1 - param2) / (param3 - param2);
      }
      
      public static function fromDecimal(param1:Number, param2:Number, param3:Number) : Number
      {
         return param1 * (param3 - param2) + param2;
      }
      
      public static function toPercent(param1:Number, param2:Number, param3:Number) : Number
      {
         return (param1 - param2) / (param3 - param2) * 100;
      }
      
      public static function fromPercent(param1:Number, param2:Number, param3:Number) : Number
      {
         return param1 / 100 * (param3 - param2) + param2;
      }
      
      public static function convertRatio(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         return Utils.fromDecimal(Utils.toDecimal(param1,param2,param3),param4,param5);
      }
      
      public static function distance(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         return Math.sqrt((param3 - param1) * (param3 - param1) + (param4 - param2) * (param4 - param2));
      }
      
      public static function convertToMegabyte(param1:Number) : String
      {
         return (param1 / 1024 / 1024).toFixed(2) + "Mb";
      }
      
      public static function getCharge(param1:Number) : int
      {
         if(param1 >= 0)
         {
            return 1;
         }
         return -1;
      }
      
      public static function getDictLength(param1:Dictionary) : int
      {
         var _loc2_:int = 0;
         for(var _loc3_ in param1)
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      public static function convertVectorToArray(param1:*) : Array
      {
         var _loc3_:Number = NaN;
         var _loc4_:uint = 0;
         var _loc2_:Array = [];
         if(param1 != null)
         {
            _loc3_ = Number(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_[_loc4_] = param1[_loc4_];
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public static function overlayObjectProperties(param1:Object, param2:Object) : Object
      {
         for(var _loc3_:String in param1)
         {
            if(param2.hasOwnProperty(_loc3_))
            {
               param2[_loc3_] = param1[_loc3_];
            }
         }
         return param2;
      }
      
      public static function ensureObjectProperty(param1:Object, param2:String, param3:* = null) : *
      {
         var _loc4_:Boolean = param1.hasOwnProperty(param2);
         if(!_loc4_)
         {
            param1[param2] = param3;
         }
         return param1[param2];
      }
      
      public static function nearestMultiple(param1:Number, param2:Number) : Number
      {
         return param2 * Math.round(param1 / param2);
      }
      
      public static function randInRange(param1:Number, param2:Number) : int
      {
         return Math.floor(param1) + Math.floor(Math.random() * (param2 + 1 - param1));
      }
      
      public static function clampToStep(param1:Number, param2:Number, param3:Number, param4:uint) : Number
      {
         if(param1 < param2)
         {
            return param2;
         }
         if(param1 > param3)
         {
            return param3;
         }
         var _loc5_:Number = (param3 - param2) / param4;
         return nearestMultiple(param1 - param2,_loc5_) + param2;
      }
      
      public static function randNumInRange(param1:Number, param2:Number) : Number
      {
         return param1 + Math.random() * (param2 - param1);
      }
      
      public static function randPtInRect(param1:Rectangle) : Point
      {
         return new Point(randInRange(param1.left,param1.right),randInRange(param1.top,param1.bottom));
      }
      
      public static function randomSubset(param1:Array, param2:int) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param2)
         {
            _loc4_ = randInRange(0,param1.length - 1);
            _loc5_.push(param1.splice(_loc4_,1)[0]);
            _loc3_++;
         }
         return _loc5_;
      }
      
      public static function anyIndex(param1:Array) : int
      {
         return randInRange(0,param1.length - 1);
      }
      
      public static function shuffleArray(param1:Array) : Array
      {
         return randomSubset(param1.concat(),param1.length);
      }
      
      public static function getVariableTimeEase(param1:Number, param2:Number, param3:Number = 0.016666666666666666, param4:Number = 1) : Number
      {
         param1 *= param2 / param3;
         return Math.min(param4,param1);
      }
   }
}

