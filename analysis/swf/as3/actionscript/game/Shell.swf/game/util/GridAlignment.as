package game.util
{
   import flash.geom.Rectangle;
   
   public class GridAlignment
   {
      
      public static const RIGHT_AND_DOWN:String = "right_and_down";
      
      public static const RIGHT_AND_UP:String = "right_and_up";
      
      public static const LEFT_AND_DOWN:String = "left_and_down";
      
      public static const LEFT_AND_UP:String = "left_and_up";
      
      public static const DOWN_AND_RIGHT:String = "down_and_right";
      
      public static const DOWN_AND_LEFT:String = "down_and_left";
      
      public static const UP_AND_RIGHT:String = "up_and_right";
      
      public static const UP_AND_LEFT:String = "up_and_left";
      
      public function GridAlignment()
      {
         super();
      }
      
      public static function distributeVertically(param1:Array, param2:Rectangle, param3:int = 1, param4:Number = 0, param5:Number = 0, param6:String = "mid_x_mid_y", param7:Function = null, param8:String = "right_and_down") : void
      {
         var _loc9_:uint = param1.length;
         if(param3 > _loc9_)
         {
            param3 = int(_loc9_);
         }
         else if(param3 < 1)
         {
            param3 = 1;
         }
         var _loc10_:int = Math.ceil(_loc9_ / param3);
         var _loc12_:Number = Number(GridAlignment.getCellDimension(param2.width,param3,param4));
         var _loc13_:Number = param2.height * (_loc12_ / param2.width);
         var _loc11_:Rectangle = new Rectangle(0,0,_loc12_,_loc13_);
         GridAlignment.distribute(param1,_loc11_,param2,param3,_loc10_,param4,param5,param6,param7,param8);
      }
      
      public static function distributeVerticallyScaled(param1:Array, param2:Rectangle, param3:int = 1, param4:Number = 0, param5:Number = 0, param6:String = "mid_x_mid_y", param7:Function = null, param8:String = "right_and_down") : void
      {
         var _loc9_:uint = param1.length;
         if(param3 > _loc9_)
         {
            param3 = int(_loc9_);
         }
         else if(param3 < 1)
         {
            param3 = 1;
         }
         var _loc10_:int = Math.ceil(_loc9_ / param3);
         var _loc12_:Number = Number(GridAlignment.getCellDimension(param2.width,param3,param4));
         var _loc13_:Number = param2.height / _loc10_;
         var _loc11_:Rectangle = new Rectangle(0,0,_loc12_,_loc13_);
         GridAlignment.distribute(param1,_loc11_,param2,param3,_loc10_,param4,param5,param6,param7,param8);
      }
      
      public static function distributeHorizontally(param1:Array, param2:Rectangle, param3:int = 1, param4:Number = 0, param5:Number = 0, param6:String = "mid_x_mid_y", param7:Function = null, param8:String = "right_and_down") : void
      {
         var _loc10_:uint = param1.length;
         if(param3 > _loc10_)
         {
            param3 = int(_loc10_);
         }
         else if(param3 < 1)
         {
            param3 = 1;
         }
         var _loc9_:int = Math.ceil(_loc10_ / param3);
         var _loc13_:Number = Number(GridAlignment.getCellDimension(param2.height,param3,param5));
         var _loc12_:Number = param2.width * (_loc13_ / param2.height);
         var _loc11_:Rectangle = new Rectangle(0,0,_loc12_,_loc13_);
         GridAlignment.distribute(param1,_loc11_,param2,_loc9_,param3,param4,param5,param6,param7,param8);
      }
      
      public static function distributeHorizontallyScaled(param1:Array, param2:Rectangle, param3:int = 1, param4:Number = 0, param5:Number = 0, param6:String = "mid_x_mid_y", param7:Function = null, param8:String = "right_and_down") : void
      {
         var _loc10_:uint = param1.length;
         if(param3 > _loc10_)
         {
            param3 = int(_loc10_);
         }
         else if(param3 < 1)
         {
            param3 = 1;
         }
         var _loc9_:int = Math.ceil(_loc10_ / param3);
         var _loc13_:Number = Number(GridAlignment.getCellDimension(param2.height,param3,param5));
         var _loc12_:Number = param2.width / _loc9_;
         var _loc11_:Rectangle = new Rectangle(0,0,_loc12_,_loc13_);
         GridAlignment.distribute(param1,_loc11_,param2,_loc9_,param3,param4,param5,param6,param7,param8);
      }
      
      public static function distributeScaledAuto(param1:Array, param2:Rectangle, param3:Number = 0, param4:Number = 0, param5:String = "mid_x_mid_y", param6:Function = null, param7:String = "right_and_down") : void
      {
         var _loc11_:Number = Math.sqrt(param1.length);
         var _loc8_:uint = Math.ceil(_loc11_);
         var _loc9_:uint = Math.round(_loc11_);
         var _loc10_:Rectangle = GridAlignment.getCell(param2,_loc8_,_loc9_,param3,param4);
         GridAlignment.distribute(param1,_loc10_,param2,_loc8_,_loc9_,param3,param4,param5,param6,param7);
      }
      
      public static function distributeScaled(param1:Array, param2:Rectangle, param3:int, param4:int, param5:Number = 0, param6:Number = 0, param7:String = "mid_x_mid_y", param8:Function = null, param9:String = "right_and_down") : void
      {
         var _loc10_:Rectangle = GridAlignment.getCell(param2,param3,param4,param5,param6);
         GridAlignment.distribute(param1,_loc10_,param2,param3,param4,param5,param6,param7,param8,param9);
      }
      
      public static function distribute(param1:Array, param2:Rectangle, param3:Rectangle, param4:int, param5:int, param6:Number = 0, param7:Number = 0, param8:String = "mid_x_mid_y", param9:Function = null, param10:String = "right_and_down") : void
      {
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         if(param9 == null)
         {
            param9 = DisplayAlignment.fitAndAlign;
         }
         var _loc18_:Number = param3.x;
         var _loc17_:Number = param3.y;
         var _loc13_:Number = param2.width + param6;
         var _loc14_:Number = param2.height + param7;
         var _loc11_:uint = param1.length;
         var _loc12_:int = -1;
         switch(param10)
         {
            case "right_and_down":
               _loc16_ = 0;
               while(_loc16_ < param5)
               {
                  param2.y = _loc17_ + _loc16_ * _loc14_;
                  _loc15_ = 0;
                  while(_loc15_ < param4)
                  {
                     param2.x = _loc18_ + _loc15_ * _loc13_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc15_++;
                  }
                  _loc16_++;
               }
               break;
            case "right_and_up":
               _loc16_ = param5 - 1;
               while(_loc16_ > -1)
               {
                  param2.y = _loc17_ + _loc16_ * _loc14_;
                  _loc15_ = 0;
                  while(_loc15_ < param4)
                  {
                     param2.x = _loc18_ + _loc15_ * _loc13_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc15_++;
                  }
                  _loc16_--;
               }
               break;
            case "left_and_down":
               _loc16_ = 0;
               while(_loc16_ < param5)
               {
                  param2.y = _loc17_ + _loc16_ * _loc14_;
                  _loc15_ = param4 - 1;
                  while(_loc15_ > -1)
                  {
                     param2.x = _loc18_ + _loc15_ * _loc13_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc15_--;
                  }
                  _loc16_++;
               }
               break;
            case "left_and_up":
               _loc16_ = param5 - 1;
               while(_loc16_ > -1)
               {
                  param2.y = _loc17_ + _loc16_ * _loc14_;
                  _loc15_ = param4 - 1;
                  while(_loc15_ > -1)
                  {
                     param2.x = _loc18_ + _loc15_ * _loc13_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc15_--;
                  }
                  _loc16_--;
               }
               break;
            case "down_and_right":
               _loc15_ = 0;
               while(_loc15_ < param4)
               {
                  param2.x = _loc18_ + _loc15_ * _loc13_;
                  _loc16_ = 0;
                  while(_loc16_ < param5)
                  {
                     param2.y = _loc17_ + _loc16_ * _loc14_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc16_++;
                  }
                  _loc15_++;
               }
               break;
            case "down_and_left":
               _loc15_ = param4 - 1;
               while(_loc15_ > -1)
               {
                  param2.x = _loc18_ + _loc15_ * _loc13_;
                  _loc16_ = 0;
                  while(_loc16_ < param5)
                  {
                     param2.y = _loc17_ + _loc16_ * _loc14_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc16_++;
                  }
                  _loc15_--;
               }
               break;
            case "up_and_right":
               _loc15_ = 0;
               while(_loc15_ < param4)
               {
                  param2.x = _loc18_ + _loc15_ * _loc13_;
                  _loc16_ = param5 - 1;
                  while(_loc16_ > -1)
                  {
                     param2.y = _loc17_ + _loc16_ * _loc14_;
                     if(++_loc12_ > _loc11_ - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc16_--;
                  }
                  _loc15_++;
               }
               break;
            case "up_and_left":
               _loc15_ = param4 - 1;
               while(_loc15_ > -1)
               {
                  param2.x = _loc18_ + _loc15_ * _loc13_;
                  _loc16_ = param5 - 1;
                  while(_loc16_ > -1)
                  {
                     param2.y = _loc17_ + _loc16_ * _loc14_;
                     if(++_loc12_ > param1.length - 1)
                     {
                        return;
                     }
                     param9(param1[_loc12_],param2,null,param8);
                     _loc16_--;
                  }
                  _loc15_--;
               }
         }
      }
      
      public static function getCellAt(param1:int, param2:int, param3:Rectangle, param4:int, param5:int, param6:Number = 0, param7:Number = 0) : Rectangle
      {
         var _loc8_:Rectangle = GridAlignment.getCell(param3,param4,param5,param6,param7);
         _loc8_.x = param3.left + param1 * (_loc8_.width + param6);
         _loc8_.y = param3.top + param2 * (_loc8_.height + param7);
         return _loc8_;
      }
      
      public static function getCell(param1:Rectangle, param2:int, param3:int, param4:Number = 0, param5:Number = 0) : Rectangle
      {
         var _loc6_:Number = Number(GridAlignment.getCellDimension(param1.width,param2,param4));
         var _loc7_:Number = Number(GridAlignment.getCellDimension(param1.height,param3,param5));
         return new Rectangle(0,0,_loc6_,_loc7_);
      }
      
      public static function getCellDimension(param1:Number, param2:uint, param3:Number = 0) : Number
      {
         param1 -= param3 * (param2 - 1);
         return param1 / param2;
      }
      
      public static function getCells(param1:Rectangle, param2:int, param3:int, param4:Number = 0, param5:Number = 0) : Vector.<Rectangle>
      {
         var _loc9_:int = 0;
         var _loc12_:Rectangle = null;
         var _loc8_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc6_:Rectangle = GridAlignment.getCell(param1,param2,param3,param4,param5);
         var _loc10_:int = -1;
         var _loc11_:int = -1;
         var _loc7_:uint = param2 * param3;
         while(++_loc11_ < _loc7_)
         {
            _loc9_ = _loc11_ % param2;
            if(_loc9_ == 0)
            {
               _loc10_++;
            }
            _loc12_ = _loc6_.clone();
            _loc12_.x = param1.x + _loc9_ * (_loc12_.width + param4);
            _loc12_.y = param1.y + _loc10_ * (_loc12_.height + param5);
            _loc8_.push(_loc12_);
         }
         return _loc8_;
      }
   }
}

