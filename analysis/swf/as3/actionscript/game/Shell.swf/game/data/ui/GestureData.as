package game.data.ui
{
   import flash.geom.Point;
   
   public class GestureData
   {
      
      public static const STOP:String = "stop";
      
      public static const PRESS:String = "press";
      
      public static const RELEASE:String = "release";
      
      public static const CLICK:String = "click";
      
      public static const MOVE:String = "move";
      
      public static const CLICK_AND_DRAG:String = "clickAndDrag";
      
      public static const MOVE_THEN_CLICK:String = "moveThenClick";
      
      public var type:String;
      
      public var start:Point;
      
      public var end:Point;
      
      public var repeat:int;
      
      public var speed:Number;
      
      public var onComplete:*;
      
      public function GestureData(param1:String = "click", param2:Point = null, param3:Point = null, param4:int = 0, param5:Number = 1, param6:* = null)
      {
         super();
         this.type = param1;
         this.start = param2;
         this.end = param3;
         this.repeat = param4;
         this.speed = param5;
         this.onComplete = param6;
      }
   }
}

