package game.util
{
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   
   public final class DisplayAlignment
   {
      
      public static const MIN_X:String = "min_x";
      
      public static const MID_X:String = "mid_x";
      
      public static const MAX_X:String = "max_x";
      
      public static const MIN_Y:String = "min_y";
      
      public static const MID_Y:String = "mid_y";
      
      public static const MAX_Y:String = "max_y";
      
      public static const MIN_X_MIN_Y:String = "min_x_min_y";
      
      public static const MID_X_MIN_Y:String = "mid_x_min_y";
      
      public static const MAX_X_MIN_Y:String = "max_x_min_y";
      
      public static const MIN_X_MID_Y:String = "min_x_mid_y";
      
      public static const MID_X_MID_Y:String = "mid_x_mid_y";
      
      public static const MAX_X_MID_Y:String = "max_x_mid_y";
      
      public static const MIN_X_MAX_Y:String = "min_x_max_y";
      
      public static const MID_X_MAX_Y:String = "mid_x_max_y";
      
      public static const MAX_X_MAX_Y:String = "max_x_max_y";
      
      public function DisplayAlignment()
      {
         super();
      }
      
      public static function stretch(param1:DisplayObject, param2:Number, param3:Number, param4:Rectangle = null) : Rectangle
      {
         param4 = param4 ? param4 : DisplayAlignment.getBounds(param1);
         return DisplayAlignment.resize(param1,param4,param2 / param4.width,param3 / param4.height);
      }
      
      public static function fit(param1:DisplayObject, param2:Number, param3:Number, param4:Rectangle = null) : Rectangle
      {
         param4 = param4 ? param4 : DisplayAlignment.getBounds(param1);
         var _loc5_:Number = Math.min(param2 / param4.width,param3 / param4.height);
         return DisplayAlignment.resize(param1,param4,_loc5_,_loc5_);
      }
      
      public static function fill(param1:DisplayObject, param2:Number, param3:Number, param4:Rectangle = null) : Rectangle
      {
         param4 = param4 ? param4 : DisplayAlignment.getBounds(param1);
         var _loc5_:Number = Math.max(param2 / param4.width,param3 / param4.height);
         return DisplayAlignment.resize(param1,param4,_loc5_,_loc5_);
      }
      
      public static function stretchAndAlign(param1:DisplayObject, param2:Rectangle, param3:Rectangle = null, param4:String = "mid_x_mid_y") : Rectangle
      {
         param3 = DisplayAlignment.stretch(param1,param2.width,param2.height,param3);
         return DisplayAlignment.alignToArea(param1,param2,param3,param4);
      }
      
      public static function fitAndAlign(param1:DisplayObject, param2:Rectangle, param3:Rectangle = null, param4:String = "mid_x_mid_y") : Rectangle
      {
         param3 = DisplayAlignment.fit(param1,param2.width,param2.height,param3);
         return DisplayAlignment.alignToArea(param1,param2,param3,param4);
      }
      
      public static function fillAndAlign(param1:DisplayObject, param2:Rectangle, param3:Rectangle = null, param4:String = "mid_x_mid_y") : Rectangle
      {
         param3 = DisplayAlignment.fill(param1,param2.width,param2.height,param3);
         return DisplayAlignment.alignToArea(param1,param2,param3,param4);
      }
      
      public static function alignToArea(param1:DisplayObject, param2:Rectangle, param3:Rectangle = null, param4:String = "mid_x_mid_y") : Rectangle
      {
         param3 = param3 ? param3.clone() : DisplayAlignment.getBounds(param1);
         switch(param4)
         {
            case "min_x_min_y":
               DisplayAlignment.alignToSide(param1,param2.left,param3,"min_x");
               DisplayAlignment.alignToSide(param1,param2.top,param3,"min_y");
               break;
            case "mid_x_min_y":
               DisplayAlignment.alignToSide(param1,param2.left + param2.width * 0.5,param3,"mid_x");
               DisplayAlignment.alignToSide(param1,param2.top,param3,"min_y");
               break;
            case "max_x_min_y":
               DisplayAlignment.alignToSide(param1,param2.right,param3,"max_x");
               DisplayAlignment.alignToSide(param1,param2.top,param3,"min_y");
               break;
            case "min_x_mid_y":
               DisplayAlignment.alignToSide(param1,param2.left,param3,"min_x");
               DisplayAlignment.alignToSide(param1,param2.top + param2.height * 0.5,param3,"mid_y");
               break;
            case "mid_x_mid_y":
               DisplayAlignment.alignToSide(param1,param2.left + param2.width * 0.5,param3,"mid_x");
               DisplayAlignment.alignToSide(param1,param2.top + param2.height * 0.5,param3,"mid_y");
               break;
            case "max_x_mid_y":
               DisplayAlignment.alignToSide(param1,param2.right,param3,"max_x");
               DisplayAlignment.alignToSide(param1,param2.top + param2.height * 0.5,param3,"mid_y");
               break;
            case "min_x_max_y":
               DisplayAlignment.alignToSide(param1,param2.left,param3,"min_x");
               DisplayAlignment.alignToSide(param1,param2.bottom,param3,"max_y");
               break;
            case "mid_x_max_y":
               DisplayAlignment.alignToSide(param1,param2.left + param2.width * 0.5,param3,"mid_x");
               DisplayAlignment.alignToSide(param1,param2.bottom,param3,"max_y");
               break;
            case "max_x_max_y":
               DisplayAlignment.alignToSide(param1,param2.right,param3,"max_x");
               DisplayAlignment.alignToSide(param1,param2.bottom,param3,"max_y");
         }
         param3.x += param1.x;
         param3.y += param1.y;
         return param3;
      }
      
      public static function alignToSide(param1:DisplayObject, param2:Number, param3:Rectangle = null, param4:String = "mid_x") : void
      {
         param3 = param3 ? param3 : DisplayAlignment.getBounds(param1);
         switch(param4)
         {
            case "min_x":
               param1.x = param2 - param3.left;
               break;
            case "mid_x":
               param1.x = param2 - param3.left - param3.width * 0.5;
               break;
            case "max_x":
               param1.x = param2 - param3.right;
               break;
            case "min_y":
               param1.y = param2 - param3.top;
               break;
            case "mid_y":
               param1.y = param2 - param3.top - param3.height * 0.5;
               break;
            case "max_y":
               param1.y = param2 - param3.bottom;
         }
      }
      
      private static function resize(param1:DisplayObject, param2:Rectangle, param3:Number, param4:Number) : Rectangle
      {
         param2 = param2.clone();
         param1.scaleX *= param3;
         param1.scaleY *= param4;
         param2.x *= param3;
         param2.y *= param4;
         param2.width *= param3;
         param2.height *= param4;
         return param2;
      }
      
      public static function getBounds(param1:DisplayObject) : Rectangle
      {
         var _loc2_:Rectangle = param1.getBounds(param1.parent);
         _loc2_.x -= param1.x;
         _loc2_.y -= param1.y;
         return _loc2_;
      }
   }
}

