package game.util
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class GeomUtils
   {
      
      public static const ANY_NUMBER:uint = 0;
      
      public function GeomUtils()
      {
         super();
      }
      
      public static function getRandomPointInRectangle(param1:Rectangle) : Point
      {
         var _loc2_:Point = new Point();
         _loc2_.x = Utils.randNumInRange(param1.left,param1.right);
         _loc2_.y = Utils.randNumInRange(param1.top,param1.bottom);
         return _loc2_;
      }
      
      public static function getPointWithinRects(param1:Rectangle, param2:Rectangle) : Point
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Number = Math.random();
         if(_loc3_ >= 0 && _loc3_ < 0.25)
         {
            _loc4_ = Utils.randNumInRange(param1.left,param2.left);
            _loc5_ = Utils.randNumInRange(param1.top,param1.bottom);
         }
         else if(_loc3_ >= 0.25 && _loc3_ < 0.5)
         {
            _loc4_ = Utils.randNumInRange(param1.left,param1.right);
            _loc5_ = Utils.randNumInRange(param1.top,param2.top);
         }
         else if(_loc3_ >= 0.5 && _loc3_ < 0.75)
         {
            _loc4_ = Utils.randNumInRange(param2.right,param1.right);
            _loc5_ = Utils.randNumInRange(param1.top,param1.bottom);
         }
         else
         {
            _loc4_ = Utils.randNumInRange(param1.left,param1.right);
            _loc5_ = Utils.randNumInRange(param2.bottom,param1.bottom);
         }
         return new Point(_loc4_,_loc5_);
      }
      
      public static function getRandomPositionOutside(param1:Number, param2:Number, param3:Number, param4:Number) : Point
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(Math.random() > 0.5)
         {
            _loc5_ = param3 - param3 * Math.random();
            if(Math.random() > 0.5)
            {
               _loc6_ = param2;
            }
            else
            {
               _loc6_ = param4;
            }
         }
         else
         {
            if(Math.random() > 0.5)
            {
               _loc5_ = param1;
            }
            else
            {
               _loc5_ = param3;
            }
            _loc6_ = param4 - param4 * Math.random();
         }
         return new Point(_loc5_,_loc6_);
      }
      
      public static function getRandomPositionInside(param1:Number, param2:Number, param3:Number, param4:Number) : Point
      {
         var _loc5_:Number = param1 + Math.random() * (param3 - param1);
         var _loc6_:Number = param2 + Math.random() * (param4 - param2);
         return new Point(_loc5_,_loc6_);
      }
      
      public static function randomInRange(param1:Number, param2:Number) : Number
      {
         return Math.random() * (param2 - param1 + 1) + param1;
      }
      
      public static function randomInt(param1:int, param2:int) : int
      {
         return int(Math.random() * (param2 - param1 + 1) + param1);
      }
      
      public static function spatialDistance(param1:Spatial, param2:Spatial) : Number
      {
         return Math.sqrt((param1.x - param2.x) * (param1.x - param2.x) + (param1.y - param2.y) * (param1.y - param2.y));
      }
      
      public static function distSquaredPt(param1:Point, param2:Point) : Number
      {
         var _loc3_:Number = param1.x - param2.x;
         var _loc4_:Number = param1.y - param2.y;
         return _loc3_ * _loc3_ + _loc4_ * _loc4_;
      }
      
      public static function distSquared(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param3;
         var _loc6_:Number = param2 - param4;
         return _loc5_ * _loc5_ + _loc6_ * _loc6_;
      }
      
      public static function dist(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param3;
         var _loc6_:Number = param2 - param4;
         return Math.sqrt(_loc5_ * _loc5_ + _loc6_ * _loc6_);
      }
      
      public static function distFromDelta(param1:Number, param2:Number) : Number
      {
         return Math.sqrt(param1 * param1 + param2 * param2);
      }
      
      public static function distPoint(param1:Point, param2:Point) : Number
      {
         return dist(param1.x,param1.y,param2.x,param2.y);
      }
      
      public static function radiansBetween(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param3;
         var _loc6_:Number = param2 - param4;
         var _loc7_:Number = Math.atan(_loc6_ / _loc5_);
         if(_loc5_ >= 0)
         {
            _loc7_ += 3.141592653589793;
         }
         return _loc7_;
      }
      
      public static function degreesBetweenPts(param1:Point, param2:Point) : Number
      {
         return degreesBetween(param1.x,param1.y,param2.x,param2.y);
      }
      
      public static function degreesBetween(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 - param3;
         var _loc6_:Number = param2 - param4;
         var _loc8_:Number = Math.atan2(_loc6_,_loc5_);
         return _loc8_ * 180 / 3.141592653589793;
      }
      
      public static function radianToDegree(param1:Number) : Number
      {
         return 180 * param1 / 3.141592653589793;
      }
      
      public static function degreeToRadian(param1:Number) : Number
      {
         return param1 / 180 * 3.141592653589793;
      }
      
      public static function getLayoutCapacity(param1:Rectangle, param2:Rectangle, param3:int, param4:int, param5:Number) : uint
      {
         var _loc9_:Boolean = false;
         var _loc7_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:uint = 0;
         if(param4 + param3 > 0)
         {
            _loc9_ = false;
            if(0 == param3 || 0 == param4)
            {
               _loc9_ = 0 == param3;
               if(_loc9_)
               {
                  _loc7_ = param2.width + param5;
                  _loc11_ = param1.height / param4;
               }
               else
               {
                  _loc7_ = param1.width / param3;
                  _loc11_ = param2.height + param5;
               }
               _loc6_ = Math.floor(param1.width / _loc7_);
               _loc8_ = Math.floor(param1.height / _loc11_);
               _loc10_ = _loc6_ * _loc8_;
            }
            else
            {
               _loc10_ = param3 * param4;
            }
         }
         return _loc10_;
      }
      
      public static function getLayoutCellRect(param1:Rectangle, param2:Rectangle, param3:int, param4:int, param5:Number) : Rectangle
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:Number = NaN;
         if(1 == param4 && 1 == param3)
         {
            _loc7_ = param1.height / param2.height;
            if(param2.width * _loc7_ > param1.width)
            {
               _loc7_ = param1.width / param2.width;
            }
            return new Rectangle(0,0,param2.width * _loc7_,param2.height * _loc7_);
         }
         if(param3 != 0 && param4 != 0)
         {
            _loc8_ = (param1.height - param5 * (param4 - 1)) / param4 / param2.height;
            _loc10_ = (param1.width - param5 * (param3 - 1)) / param3 / param2.width;
            _loc7_ = Math.min(_loc10_,_loc8_);
            return new Rectangle(0,0,param2.width * _loc7_,param2.height * _loc7_);
         }
         var _loc9_:Number = 0;
         var _loc6_:Number = 0;
         if(param3 == 0)
         {
            _loc9_ = (param1.height - param5 * (param4 + 1)) / param4;
            _loc6_ = _loc9_ * (param2.width / param2.height);
         }
         else
         {
            _loc6_ = (param1.width - param5 * (param3 + 1)) / param3;
            _loc9_ = _loc6_ * (param2.height / param2.width);
         }
         return new Rectangle(0,0,_loc6_,_loc9_);
      }
      
      public static function getGridRects(param1:int, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number, param7:Boolean = true) : Vector.<Rectangle>
      {
         var _loc8_:Vector.<Rectangle> = undefined;
         if(param7)
         {
            _loc8_ = calculateHorizontalGrid(param1,param2,param3,param4,param5,param6);
         }
         else
         {
            _loc8_ = calculateVerticalGrid(param1,param2,param3,param4,param5,param6);
         }
         return _loc8_;
      }
      
      public static function getGridRectsCondensed(param1:int, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number = 0, param7:Boolean = true) : Vector.<Rectangle>
      {
         var _loc8_:Vector.<Rectangle> = undefined;
         if(param7)
         {
            _loc8_ = calculateHorizontalGridCondensed(param1,param2,param3,param4,param5,param6);
         }
         else
         {
            _loc8_ = calculateVerticalGridCondensed(param1,param2,param3,param4,param5,param6);
         }
         return _loc8_;
      }
      
      private static function calculateHorizontalGrid(param1:int, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number = 0) : Vector.<Rectangle>
      {
         var _loc13_:Rectangle = null;
         var _loc12_:Number = NaN;
         var _loc14_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:uint = getLayoutCapacity(param2,param3,param4,param5,param6);
         var _loc15_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc9_:Number = param3.width + param6;
         var _loc16_:Number = param3.height + param6;
         var _loc8_:int = Math.floor(param2.width / _loc9_);
         var _loc17_:int = Math.min(param5,Math.ceil(param1 / _loc8_));
         var _loc10_:int = int(param1 < _loc11_ ? _loc8_ : Math.ceil(param1 / _loc17_));
         if(_loc17_ < 2)
         {
            _loc12_ = (param2.height - param3.height) / 2;
         }
         _loc14_ = 0;
         while(_loc14_ < _loc17_)
         {
            if(_loc17_ >= 2)
            {
               _loc12_ = param2.top + _loc14_ * _loc16_;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc10_)
            {
               if(!param1--)
               {
                  break;
               }
               _loc13_ = param3.clone();
               _loc13_.offset(param2.left + _loc7_ * _loc9_,_loc12_);
               _loc15_.push(_loc13_);
               _loc7_++;
            }
            _loc14_++;
         }
         return _loc15_;
      }
      
      private static function calculateHorizontalGridCondensed(param1:int, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number = 0) : Vector.<Rectangle>
      {
         var _loc15_:Rectangle = null;
         var _loc13_:int = 0;
         var _loc7_:int = 0;
         var _loc16_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc18_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc9_:Number = param3.width + param6;
         var _loc19_:Number = param3.height + param6;
         var _loc8_:int = Math.floor(param2.width / _loc9_);
         var _loc17_:Number = param2.x;
         if(param1 <= param5)
         {
            _loc12_ = param2.x + (param2.width - param1 * _loc9_ + param6) * 0.5;
            _loc11_ = param2.y + (param2.height - _loc19_) * 0.5;
            _loc10_ = 0;
            while(_loc10_ < param1)
            {
               _loc15_ = param3.clone();
               _loc15_.x = _loc12_ + _loc10_ * _loc9_;
               _loc15_.y = _loc11_;
               _loc18_.push(_loc15_);
               _loc10_++;
            }
         }
         else if(param1 <= param5 * _loc8_)
         {
            _loc7_ = Math.ceil(param1 / _loc8_);
            _loc13_ = Math.ceil(param1 / _loc7_);
            _loc12_ = param2.x + (param2.width - _loc13_ * _loc9_) * 0.5;
            _loc11_ = param2.y + (param2.height - _loc7_ * _loc19_) * 0.5;
            _loc16_ = 0;
            _loc14_ = 0;
            _loc10_ = 0;
            while(_loc10_ < param1)
            {
               _loc15_ = param3.clone();
               _loc15_.x = _loc12_ + _loc14_ * _loc9_;
               _loc15_.y = _loc11_ + _loc16_ * _loc19_;
               _loc18_.push(_loc15_);
               if(++_loc16_ == _loc7_)
               {
                  _loc16_ = 0;
                  _loc14_++;
               }
               _loc10_++;
            }
         }
         else
         {
            _loc7_ = param5;
            _loc13_ = param4;
            _loc11_ = param2.y + (param2.height - _loc7_ * _loc19_) * 0.5;
            _loc16_ = 0;
            _loc14_ = 0;
            _loc10_ = 0;
            while(_loc10_ < param1)
            {
               _loc15_ = param3.clone();
               _loc15_.x = param2.x + _loc14_ * _loc9_;
               _loc15_.y = _loc11_ + _loc16_ * _loc19_;
               _loc18_.push(_loc15_);
               if(++_loc16_ == _loc7_)
               {
                  _loc16_ = 0;
                  _loc14_++;
               }
               _loc10_++;
            }
         }
         return _loc18_;
      }
      
      private static function calculateVerticalGrid(param1:int, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number = 0) : Vector.<Rectangle>
      {
         var _loc13_:Rectangle = null;
         var _loc12_:Number = NaN;
         var _loc7_:int = 0;
         var _loc14_:int = 0;
         var _loc10_:uint = getLayoutCapacity(param2,param3,param4,param5,param6);
         var _loc15_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc8_:Number = param3.width + param6;
         var _loc16_:Number = param3.height + param6;
         var _loc11_:int = Math.floor(param2.height / _loc16_);
         var _loc9_:int = Math.min(param4,Math.ceil(param1 / _loc11_));
         var _loc17_:int = int(param1 < _loc10_ ? _loc11_ : Math.ceil(param1 / _loc9_));
         if(_loc9_ < 2)
         {
            _loc12_ = (param2.width - param3.width) / 2;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc9_)
         {
            if(_loc9_ >= 2)
            {
               _loc12_ = param2.left + _loc7_ * _loc8_;
            }
            _loc14_ = 0;
            while(_loc14_ < _loc17_)
            {
               if(!param1--)
               {
                  break;
               }
               _loc13_ = param3.clone();
               _loc13_.x = _loc12_;
               _loc13_.y = param2.y + param6 + _loc14_ * _loc16_;
               _loc15_.push(_loc13_);
               _loc14_++;
            }
            _loc7_++;
         }
         return _loc15_;
      }
      
      private static function calculateVerticalGridCondensed(param1:int, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number = 0) : Vector.<Rectangle>
      {
         var _loc14_:Rectangle = null;
         var _loc11_:int = 0;
         var _loc7_:int = 0;
         var _loc15_:int = 0;
         var _loc12_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc8_:int = 0;
         var _loc19_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc9_:Number = param3.height + param6;
         var _loc13_:Number = param3.width + param6;
         var _loc10_:int = Math.floor(param2.height / _loc9_);
         var _loc18_:Number = param2.y;
         if(param1 <= param4)
         {
            _loc16_ = param2.x + (param2.width - _loc13_ + param6) * 0.5;
            _loc17_ = param2.y + (param2.height - param1 * _loc9_) * 0.5;
            _loc8_ = 0;
            while(_loc8_ < param1)
            {
               _loc14_ = param3.clone();
               _loc14_.x = _loc16_;
               _loc14_.y = _loc17_ + _loc8_ * _loc9_;
               _loc19_.push(_loc14_);
               _loc8_++;
            }
         }
         else if(param1 <= param4 * _loc10_)
         {
            _loc11_ = Math.ceil(param1 / _loc10_);
            _loc7_ = Math.ceil(param1 / _loc11_);
            _loc16_ = param2.x + (param2.width - (_loc11_ * _loc13_ + param6)) * 0.5;
            _loc17_ = param2.y + (param2.height - _loc7_ * _loc9_) * 0.5;
            _loc15_ = 0;
            _loc12_ = 0;
            _loc8_ = 0;
            while(_loc8_ < param1)
            {
               _loc14_ = param3.clone();
               _loc14_.x = param6 + _loc16_ + _loc12_ * _loc13_;
               _loc14_.y = param6 + _loc17_ + _loc15_ * _loc9_;
               _loc19_.push(_loc14_);
               if(++_loc15_ == _loc7_)
               {
                  _loc15_ = 0;
                  _loc12_++;
               }
               _loc8_++;
            }
         }
         else
         {
            _loc7_ = param5;
            _loc11_ = param4;
            _loc16_ = param2.x + (param2.width - _loc11_ * _loc13_) * 0.5;
            _loc15_ = 0;
            _loc12_ = 0;
            _loc8_ = 0;
            while(_loc8_ < param1)
            {
               _loc14_ = param3.clone();
               _loc14_.x = param6 + _loc12_ * _loc13_;
               _loc14_.y = param6 + _loc15_ * _loc9_;
               _loc19_.push(_loc14_);
               if(++_loc15_ == _loc7_)
               {
                  _loc15_ = 0;
                  _loc12_++;
               }
               _loc8_++;
            }
         }
         return _loc19_;
      }
      
      public static function getPointOffsetFromRotation(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Point
      {
         param3 *= 3.141592653589793 / 180;
         var _loc7_:Number = Math.cos(param3);
         var _loc8_:Number = Math.sin(param3);
         var _loc6_:Point = new Point();
         _loc6_.x = _loc7_ * param4 - _loc8_ * param5 + param1;
         _loc6_.y = _loc8_ * param4 + _loc7_ * param5 + param2;
         return _loc6_;
      }
      
      public static function radiansBetweenPts(param1:Point, param2:Point) : Number
      {
         return radiansBetween(param1.x,param1.y,param2.x,param2.y);
      }
      
      public static function lineIntersection(param1:Point, param2:Point, param3:Point, param4:Point) : Point
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param1.x == param2.x && param1.y == param2.y || param3.x == param4.x && param3.y == param4.y)
         {
            return null;
         }
         if(param1 == param3 || param1 == param4 || param2 == param3 || param2 == param4)
         {
            return null;
         }
         param2 = param2.clone();
         param3 = param3.clone();
         param4 = param4.clone();
         param2.offset(-param1.x,-param1.y);
         param3.offset(-param1.x,-param1.y);
         param4.offset(-param1.x,-param1.y);
         _loc6_ = param2.length;
         _loc7_ = param2.x / _loc6_;
         _loc8_ = param2.y / _loc6_;
         param3 = new Point(param3.x * _loc7_ + param3.y * _loc8_,param3.y * _loc7_ - param3.x * _loc8_);
         param4 = new Point(param4.x * _loc7_ + param4.y * _loc8_,param4.y * _loc7_ - param4.x * _loc8_);
         if(param3.y < 0 && param4.y < 0 || param3.y >= 0 && param4.y >= 0)
         {
            return null;
         }
         _loc5_ = param4.x + (param3.x - param4.x) * param4.y / (param4.y - param3.y);
         if(_loc5_ < 0 || _loc5_ > _loc6_)
         {
            return null;
         }
         return new Point(param1.x + _loc5_ * _loc7_,param1.y + _loc5_ * _loc8_);
      }
      
      public static function lineIntersectLine(param1:Point, param2:Point, param3:Point, param4:Point, param5:Boolean = true) : Boolean
      {
         var _loc6_:Point = null;
         var _loc10_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         _loc10_ = param2.y - param1.y;
         _loc8_ = param1.x - param2.x;
         _loc7_ = param2.x * param1.y - param1.x * param2.y;
         _loc12_ = param4.y - param3.y;
         _loc11_ = param3.x - param4.x;
         _loc9_ = param4.x * param3.y - param3.x * param4.y;
         var _loc13_:Number = _loc10_ * _loc11_ - _loc12_ * _loc8_;
         if(_loc13_ == 0)
         {
            return false;
         }
         _loc6_ = new Point();
         _loc6_.x = (_loc8_ * _loc9_ - _loc11_ * _loc7_) / _loc13_;
         _loc6_.y = (_loc12_ * _loc7_ - _loc10_ * _loc9_) / _loc13_;
         if(param5)
         {
            if(Math.pow(_loc6_.x - param2.x,2) + Math.pow(_loc6_.y - param2.y,2) > Math.pow(param1.x - param2.x,2) + Math.pow(param1.y - param2.y,2))
            {
               return false;
            }
            if(Math.pow(_loc6_.x - param1.x,2) + Math.pow(_loc6_.y - param1.y,2) > Math.pow(param1.x - param2.x,2) + Math.pow(param1.y - param2.y,2))
            {
               return false;
            }
            if(Math.pow(_loc6_.x - param4.x,2) + Math.pow(_loc6_.y - param4.y,2) > Math.pow(param3.x - param4.x,2) + Math.pow(param3.y - param4.y,2))
            {
               return false;
            }
            if(Math.pow(_loc6_.x - param3.x,2) + Math.pow(_loc6_.y - param3.y,2) > Math.pow(param3.x - param4.x,2) + Math.pow(param3.y - param4.y,2))
            {
               return false;
            }
         }
         return true;
      }
      
      public static function lineRectCollision(param1:Rectangle, param2:Rectangle, param3:Boolean = true) : Boolean
      {
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         if(!param1.intersects(param2))
         {
            return false;
         }
         if(param3)
         {
            _loc4_ = new Point(param2.x,param2.y);
            _loc5_ = new Point(param2.x + param2.width,param2.y + param2.height);
         }
         else
         {
            _loc4_ = new Point(param2.x,param2.y + param2.height);
            _loc5_ = new Point(param2.x + param2.width,param2.y);
         }
         var _loc6_:Point = new Point(param1.x,param1.y);
         var _loc7_:Point = new Point(param1.x + param1.width,param1.y);
         var _loc8_:Point = new Point(param1.x,param1.y + param1.height);
         if(!lineIntersectLine(_loc4_,_loc5_,_loc6_,_loc7_))
         {
            if(!lineIntersectLine(_loc4_,_loc5_,_loc6_,_loc8_))
            {
               _loc6_.x = _loc7_.x;
               _loc6_.y = _loc8_.y;
               if(!lineIntersectLine(_loc4_,_loc5_,_loc7_,_loc6_))
               {
                  if(!lineIntersectLine(_loc4_,_loc5_,_loc8_,_loc6_))
                  {
                     return false;
                  }
               }
            }
         }
         return true;
      }
   }
}

