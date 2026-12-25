package game.util
{
   import flash.geom.Point;
   
   public class PointUtils
   {
      
      public function PointUtils()
      {
         super();
      }
      
      public static function times(param1:Point, param2:Number) : Point
      {
         return new Point(param1.x * param2,param1.y * param2);
      }
      
      public static function multiply(param1:Point, param2:Point) : Point
      {
         return new Point(param1.x * param2.x,param1.y * param2.y);
      }
      
      public static function getRadiansBetweenPoints(param1:Point, param2:Point) : Number
      {
         return Math.atan2(param2.y - param1.y,param2.x - param1.x);
      }
      
      public static function getRadiansOfTrajectory(param1:Point) : Number
      {
         return Math.atan2(param1.y,param1.x);
      }
      
      public static function getUnitDirectionOfAngle(param1:Number) : Point
      {
         return new Point(Math.cos(param1),Math.sin(param1));
      }
      
      public static function getUnitDirectionOfVector(param1:Point) : Point
      {
         var _loc2_:Number = getRadiansOfTrajectory(param1);
         return getUnitDirectionOfAngle(_loc2_);
      }
      
      public static function getMagnitude(param1:Point) : Number
      {
         return Math.sqrt(param1.x * param1.x + param1.y * param1.y);
      }
      
      public static function createTrajectory(param1:Number, param2:Number) : Point
      {
         var _loc3_:Point = getUnitDirectionOfAngle(param1);
         return times(_loc3_,param2);
      }
   }
}

