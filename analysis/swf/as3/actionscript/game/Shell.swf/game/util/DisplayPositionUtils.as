package game.util
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.motion.Edge;
   
   public class DisplayPositionUtils
   {
      
      public function DisplayPositionUtils()
      {
         super();
      }
      
      public static function position(param1:DisplayObject, param2:String, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0, param7:Number = 0, param8:Number = 0) : void
      {
         switch(param2)
         {
            case "bottomLeft":
               param1.x = param5 + param7;
               param1.y = param4 - param1.height - param6 + param8;
               break;
            case "bottomRight":
               param1.x = param3 - param1.width - param5 + param7;
               param1.y = param4 - param1.height - param6 + param8;
               break;
            case "bottomCenter":
               param1.x = param7 + param3 * 0.5 - param1.width * 0.5;
               param1.y = param4 - param1.height - param6 + param8;
               break;
            case "topLeft":
               param1.x = param5 + param7;
               param1.y = param6 + param8;
               break;
            case "topRight":
               param1.x = param3 - param1.width - param5 + param7;
               param1.y = param6 + param8;
               break;
            case "topCenter":
               param1.x = param7 + param3 * 0.5 - param1.width * 0.5;
               param1.y = param6 + param8;
               break;
            case "center":
               param1.x = param7 + param3 * 0.5 - param1.width * 0.5;
               param1.y = param8 + param4 * 0.5 - param1.height * 0.5;
               break;
            case "leftCenter":
               param1.x = param5 + param7;
               param1.y = param8 + param4 * 0.5 - param1.height * 0.5;
               break;
            case "rightCenter":
               param1.x = param3 - param1.width - param5 + param7;
               param1.y = param8 + param4 * 0.5 - param1.height * 0.5;
         }
      }
      
      public static function positionAbsolute(param1:DisplayObject, param2:String, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0, param7:Number = 0, param8:Number = 0) : void
      {
         switch(param2)
         {
            case "bottomLeft":
               param1.x = param5 + param7;
               param1.y = param4 - param6 + param8;
               break;
            case "bottomRight":
               param1.x = param3 - param5 + param7;
               param1.y = param4 - param6 + param8;
               break;
            case "bottomCenter":
               param1.x = param7 + param3 * 0.5;
               param1.y = param4 - param6 + param8;
               break;
            case "topLeft":
               param1.x = param5 + param7;
               param1.y = param6 + param8;
               break;
            case "topRight":
               param1.x = param3 - param5 + param7;
               param1.y = param6 + param8;
               break;
            case "topCenter":
               param1.x = param7 + param3 * 0.5;
               param1.y = param6 + param8;
               break;
            case "center":
               param1.x = param7 + param3 * 0.5;
               param1.y = param8 + param4 * 0.5;
               break;
            case "leftCenter":
               param1.x = param5 + param7;
               param1.y = param8 + param4 * 0.5;
               break;
            case "rightCenter":
               param1.x = param3 - param5 + param7;
               param1.y = param8 + param4 * 0.5;
         }
      }
      
      public static function getPosition(param1:String, param2:Number, param3:Number, param4:Number = 0, param5:Number = 0, param6:Number = 0, param7:Number = 0) : Point
      {
         var _loc8_:Point = new Point();
         switch(param1)
         {
            case "bottomLeft":
               _loc8_.x = param4 + param6;
               _loc8_.y = param3 - param5 + param7;
               break;
            case "bottomRight":
               _loc8_.x = param2 - param4 + param6;
               _loc8_.y = param3 - param5 + param7;
               break;
            case "bottomCenter":
               _loc8_.x = param6 + param2 * 0.5;
               _loc8_.y = param3 - param5 + param7;
               break;
            case "topLeft":
               _loc8_.x = param4 + param6;
               _loc8_.y = param5 + param7;
               break;
            case "topRight":
               _loc8_.x = param2 - param4 + param6;
               _loc8_.y = param5 + param7;
               break;
            case "topCenter":
               _loc8_.x = param6 + param2 * 0.5;
               _loc8_.y = param5 + param7;
               break;
            case "center":
               _loc8_.x = param6 + param2 * 0.5;
               _loc8_.y = param7 + param3 * 0.5;
               break;
            case "leftCenter":
               _loc8_.x = param4 + param6;
               _loc8_.y = param7 + param3 * 0.5;
               break;
            case "rightCenter":
               _loc8_.x = param2 - param4 + param6;
               _loc8_.y = param7 + param3 * 0.5;
         }
         return _loc8_;
      }
      
      public static function positionEntity(param1:Entity, param2:String, param3:Number, param4:Number, param5:Number = 0, param6:Number = 0, param7:String = "center") : void
      {
         var _loc13_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc12_:Edge = null;
         var _loc10_:Display = null;
         var _loc15_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc16_:Spatial = param1.get(Spatial);
         if(_loc16_)
         {
            _loc12_ = param1.get(Edge);
            if(_loc12_)
            {
               _loc13_ = _loc12_.rectangle.top;
               _loc9_ = _loc12_.rectangle.bottom;
               _loc11_ = _loc12_.rectangle.right;
               _loc14_ = _loc12_.rectangle.left;
            }
            else
            {
               _loc10_ = param1.get(Display);
               if(!(_loc10_ && _loc10_.displayObject))
               {
                  return;
               }
               _loc15_ = Number(_loc10_.displayObject.width);
               _loc8_ = Number(_loc10_.displayObject.height);
               switch(param7)
               {
                  case "bottomLeft":
                     _loc13_ = _loc8_;
                     _loc9_ = 0;
                     _loc11_ = _loc15_;
                     _loc14_ = 0;
                     break;
                  case "bottomRight":
                     _loc13_ = _loc8_;
                     _loc9_ = 0;
                     _loc11_ = 0;
                     _loc14_ = _loc15_;
                     break;
                  case "bottomCenter":
                     _loc13_ = _loc8_;
                     _loc9_ = 0;
                     _loc11_ = _loc15_ / 2;
                     _loc14_ = _loc15_ / 2;
                     break;
                  case "topLeft":
                     _loc13_ = 0;
                     _loc9_ = _loc8_;
                     _loc11_ = _loc15_;
                     _loc14_ = 0;
                     break;
                  case "topRight":
                     _loc13_ = 0;
                     _loc9_ = _loc8_;
                     _loc11_ = 0;
                     _loc14_ = _loc15_;
                     break;
                  case "topCenter":
                     _loc13_ = 0;
                     _loc9_ = _loc8_;
                     _loc11_ = _loc15_ / 2;
                     _loc14_ = _loc15_ / 2;
                     break;
                  case "center":
                     _loc13_ = _loc8_ / 2;
                     _loc9_ = _loc8_ / 2;
                     _loc11_ = _loc15_ / 2;
                     _loc14_ = _loc15_ / 2;
                     break;
                  case "leftCenter":
                     _loc13_ = _loc8_ / 2;
                     _loc9_ = _loc8_ / 2;
                     _loc11_ = _loc15_;
                     _loc14_ = 0;
                     break;
                  case "rightCenter":
                     _loc13_ = _loc8_ / 2;
                     _loc9_ = _loc8_ / 2;
                     _loc11_ = 0;
                     _loc14_ = _loc15_;
               }
               _loc13_ = _loc9_ = _loc10_.displayObject.height / 2;
               _loc11_ = _loc14_ = _loc10_.displayObject.width / 2;
            }
            switch(param2)
            {
               case "bottomLeft":
                  _loc16_.x = _loc14_ + param5;
                  _loc16_.y = param4 - _loc9_ + param6;
                  break;
               case "bottomRight":
                  _loc16_.x = param3 - _loc11_ + param5;
                  _loc16_.y = param4 - _loc9_ + param6;
                  break;
               case "bottomCenter":
                  _loc16_.x = param5 + param3 * 0.5;
                  _loc16_.y = param4 - _loc9_ + param6;
                  break;
               case "topLeft":
                  _loc16_.x = _loc14_ + param5;
                  _loc16_.y = _loc13_ + param6;
                  break;
               case "topRight":
                  _loc16_.x = param3 - _loc11_ + param5;
                  _loc16_.y = _loc13_ + param6;
                  break;
               case "topCenter":
                  _loc16_.x = param5 + param3 * 0.5;
                  _loc16_.y = _loc13_ + param6;
                  break;
               case "center":
                  _loc16_.x = param5 + param3 * 0.5;
                  _loc16_.y = param6 + param4 * 0.5;
                  break;
               case "leftCenter":
                  _loc16_.x = _loc14_ + param5;
                  _loc16_.y = param4 - _loc9_ + param6;
                  break;
               case "rightCenter":
                  _loc16_.x = param3 - _loc11_ + param5;
                  _loc16_.y = param4 - _loc9_ + param6;
            }
         }
      }
      
      public static function fitToDimensions(param1:DisplayObject, param2:Number, param3:Number, param4:Boolean) : void
      {
         param1.width = param2;
         param1.height = param3;
         if(param1.scaleX > param1.scaleY)
         {
            param1.scaleX = param1.scaleY;
         }
         else
         {
            param1.scaleY = param1.scaleX;
         }
         if(param4)
         {
            centerWithinDimensions(param1,param2,param3);
         }
      }
      
      public static function fitToSingleDimension(param1:DisplayObject, param2:Number, param3:Boolean = true) : void
      {
         if(param3)
         {
            param1.width = param2;
            param1.scaleY = param1.scaleX;
         }
         else
         {
            param1.height = param2;
            param1.scaleX = param1.scaleY;
         }
      }
      
      public static function fillDimensions(param1:DisplayObject, param2:Number, param3:Number) : void
      {
         param1.width = param2;
         param1.height = param3;
         if(param1.scaleX < param1.scaleY)
         {
            param1.scaleX = param1.scaleY;
         }
         else
         {
            param1.scaleY = param1.scaleX;
         }
      }
      
      public static function fitToStage(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:Number, param6:Boolean) : void
      {
         var _loc9_:Number = NaN;
         var _loc8_:Number = param5 / param3;
         var _loc11_:Number = param4 / param2;
         var _loc7_:Number = param1.width;
         var _loc10_:Number = param1.height;
         if(_loc8_ > _loc11_)
         {
            _loc9_ = _loc11_;
         }
         else
         {
            _loc9_ = _loc8_;
         }
         if(_loc9_ != 1)
         {
            param1.scaleX = param1.scaleY = _loc9_;
            if(param6)
            {
               centerWithinDimensions(param1,param4,param5,_loc7_ * _loc9_,_loc10_ * _loc9_);
            }
         }
      }
      
      public static function centerWithinArea(param1:DisplayObject, param2:Number, param3:Number, param4:DisplayObject = null) : void
      {
         var _loc7_:DisplayObject = param1;
         if(param4)
         {
            _loc7_ = param4;
         }
         var _loc5_:Rectangle = _loc7_.getBounds(_loc7_.stage);
         var _loc6_:Point = param1.localToGlobal(new Point(0,0));
         if(param2 != param1.width)
         {
            param1.x += (param2 - _loc7_.width) * 0.5;
            param1.x += _loc6_.x - _loc5_.left;
         }
         if(param3 != param1.height)
         {
            param1.y += (param3 - _loc7_.height) * 0.5;
            param1.y += _loc6_.y - _loc5_.top;
         }
      }
      
      public static function centerWithinDimensions(param1:DisplayObject, param2:Number, param3:Number, param4:Number = NaN, param5:Number = NaN) : void
      {
         if(isNaN(param4))
         {
            param4 = param1.width;
         }
         if(isNaN(param5))
         {
            param5 = param1.height;
         }
         var _loc6_:Number = param2 - param4;
         var _loc7_:Number = param3 - param5;
         param1.x = _loc6_ * 0.5;
         param1.y = _loc7_ * 0.5;
      }
   }
}

