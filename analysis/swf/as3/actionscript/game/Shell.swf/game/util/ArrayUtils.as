package game.util
{
   import flash.geom.Point;
   
   public class ArrayUtils
   {
      
      public function ArrayUtils()
      {
         super();
      }
      
      public static function getRandomElement(param1:Array) : *
      {
         return param1[Math.floor(Math.random() * param1.length)];
      }
      
      public static function getRandomElementVector(param1:*) : *
      {
         return param1[Math.floor(Math.random() * param1.length)];
      }
      
      public static function addPrefix(param1:Array, param2:String) : void
      {
         var _loc3_:uint = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            param1[_loc3_] = param2 + param1[_loc3_];
            _loc3_++;
         }
      }
      
      public static function merge(param1:Array, param2:Array) : Array
      {
         var _loc3_:int = 0;
         _loc3_;
         while(_loc3_ < param2.length)
         {
            param1.push(param2[_loc3_]);
            _loc3_++;
         }
         return param1;
      }
      
      public static function arrayPopulation(param1:Array) : uint
      {
         var _loc3_:uint = 0;
         var _loc2_:uint = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_])
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function firstEmptyIndex(param1:Array) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(!param1[_loc2_])
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public static function numOccurences(param1:Object, param2:Array) : uint
      {
         var _loc4_:int = 0;
         var _loc3_:uint = 0;
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc4_ = param2.indexOf(param1,_loc4_);
            if(-1 == _loc4_)
            {
               break;
            }
            _loc3_++;
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function convertAssociativeArrayToURLEncoding(param1:Object, param2:String, param3:Object) : void
      {
         for(var _loc4_:String in param1)
         {
            param3[param2 + "[" + _loc4_ + "]"] = param1[_loc4_];
         }
      }
      
      public static function getMatchingElement(param1:String, param2:Array) : String
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            if(String(param2[_loc3_]).indexOf(param1) > -1)
            {
               return param2[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function getMatchingElements(param1:String, param2:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            if(String(param2[_loc4_]).indexOf(param1) > -1)
            {
               _loc3_.push(param2[_loc4_]);
            }
            _loc4_++;
         }
         if(_loc3_.length > 0)
         {
            return _loc3_;
         }
         return null;
      }
      
      public static function copy2DArray(param1:Array) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_[_loc2_] = param1[_loc2_].slice();
            _loc2_++;
         }
         return _loc3_;
      }
      
      public static function shuffleArray(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc3_:* = undefined;
         var _loc7_:int = 0;
         var _loc6_:* = undefined;
         var _loc2_:int = 0;
         var _loc4_:* = param1[param1.length - 1];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = param1[_loc5_];
            _loc7_ = Math.floor(Math.random() * param1.length);
            param1[_loc5_] = param1[_loc7_];
            param1[_loc7_] = _loc3_;
            _loc5_++;
         }
         if(param1[0] == _loc4_)
         {
            _loc6_ = param1[0];
            _loc2_ = Math.ceil(Math.random() * (param1.length - 1));
            param1[0] = param1[_loc2_];
            param1[_loc2_] = _loc6_;
         }
      }
      
      public static function removeElement(param1:*, param2:Array) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_] == param1)
            {
               param2.splice(_loc3_,1);
            }
            else
            {
               _loc3_++;
            }
         }
      }
      
      public static function removePoint(param1:Point, param2:Array) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_].x == param1.x && param2[_loc3_].y == param1.y)
            {
               param2.splice(_loc3_,1);
            }
            else
            {
               _loc3_++;
            }
         }
      }
      
      public static function removeElements(param1:Array, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               if(param2[_loc3_] == param1[_loc4_])
               {
                  param2.splice(_loc3_,1);
                  _loc3_--;
               }
               _loc3_++;
            }
            _loc4_++;
         }
      }
      
      public static function searchArray(param1:*, param2:Array) : Boolean
      {
         var _loc3_:Number = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_] == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public static function findElements(param1:Array, param2:Array, param3:Boolean) : Array
      {
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = 0;
            while(_loc4_ < param2.length)
            {
               if(param2[_loc4_] == param1[_loc5_])
               {
                  if(param3)
                  {
                     _loc6_.push(param2[_loc4_]);
                  }
                  else if(!searchArray(param2[_loc4_],_loc6_))
                  {
                     _loc6_.push(param2[_loc4_]);
                  }
               }
               _loc4_++;
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public static function removeDupes(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         param1 = param1.sort();
         while(param1.length > _loc3_)
         {
            if(!searchArray(param1[_loc3_],param1.slice(_loc3_ + 1)))
            {
               _loc2_.push(param1[_loc3_]);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public static function getIndex(param1:*, param2:Array) : Number
      {
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            if(param2[_loc3_] == param1)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public static function rotate2DArray(param1:Array) : Array
      {
         var _loc6_:Number = NaN;
         var _loc3_:Array = null;
         var _loc7_:Number = NaN;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = int(param1[0].length);
         var _loc2_:Array = new Array(_loc5_);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = new Array(_loc4_);
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               _loc3_[_loc7_] = param1[_loc4_ - 1 - _loc7_][_loc6_];
               _loc7_++;
            }
            _loc2_[_loc6_] = _loc3_;
            _loc6_++;
         }
         return _loc2_;
      }
      
      public static function trace2DArray(param1:Array) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:String = "[";
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(_loc3_ != 0)
            {
               _loc2_ += " ";
            }
            _loc2_ += "[" + param1[_loc3_].join(",") + "]";
            if(_loc3_ != param1.length - 1)
            {
               _loc2_ += ",\n";
            }
            _loc3_++;
         }
         trace(_loc2_ + "]");
      }
      
      public static function convertArrayToURLEncoding(param1:Array, param2:String, param3:Object) : void
      {
         var _loc4_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            param3[param2 + "[" + _loc4_ + "]"] = param1[_loc4_];
            _loc4_++;
         }
      }
      
      public static function fillArray(param1:Array, param2:*, param3:Number = NaN) : void
      {
         var _loc4_:Number = NaN;
         if(isNaN(param3))
         {
            param3 = param1.length;
         }
         else
         {
            param1 = new Array(param3);
         }
         _loc4_ = 0;
         while(_loc4_ < param3)
         {
            param1[_loc4_] = param2;
            _loc4_++;
         }
      }
      
      public static function reverse(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Number = NaN;
         _loc3_ = 0;
         while(_loc3_ < Math.floor(param1.length * 0.5))
         {
            _loc2_ = param1[_loc3_];
            param1[_loc3_] = param1[param1.length - _loc3_ - 1];
            param1[param1.length - _loc3_ - 1] = _loc2_;
            _loc3_++;
         }
      }
      
      public static function traceObject(param1:Object, param2:String = "") : void
      {
         for(var _loc3_:String in param1)
         {
            if(typeof param1[_loc3_] == "object")
            {
               trace(param2 + " : " + _loc3_ + " contains : ");
               traceObject(param1[_loc3_],param2);
               trace(param2 + " : " + _loc3_ + " end");
            }
            else
            {
               trace(param2 + " : " + _loc3_ + " : " + param1[_loc3_]);
            }
         }
      }
   }
}

