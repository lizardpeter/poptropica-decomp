package game.util
{
   public final class Alignment
   {
      
      public static const LEFT:int = 1;
      
      public static const CENTER:int = 2;
      
      public static const RIGHT:int = 4;
      
      public static const JUSTIFY:int = 8;
      
      public function Alignment()
      {
         super();
      }
      
      public static function align(param1:Array, param2:String, param3:int, param4:Number, param5:Number) : void
      {
         var _loc7_:uint = param1.length;
         var _loc6_:uint = 0;
         switch(param3 - 1)
         {
            case 0:
               while(_loc6_ < _loc7_)
               {
                  Alignment.leftAtIndex(param1[_loc6_],param2,param4,param5,_loc6_);
                  _loc6_++;
               }
               break;
            case 1:
               while(_loc6_ < _loc7_)
               {
                  Alignment.centerAtIndex(param1[_loc6_],param2,param4,param5,_loc6_,_loc7_);
                  _loc6_++;
               }
               break;
            case 3:
               while(_loc6_ < _loc7_)
               {
                  Alignment.rightAtIndex(param1[_loc6_],param2,param4,param5,_loc6_,_loc7_);
                  _loc6_++;
               }
               break;
            case 7:
               while(_loc6_ < _loc7_)
               {
                  Alignment.justifyAtIndex(param1[_loc6_],param2,param4,param5,_loc6_,_loc7_);
                  _loc6_++;
               }
         }
      }
      
      public static function alignAtIndex(param1:Object, param2:String, param3:int, param4:Number, param5:Number, param6:int, param7:uint) : void
      {
         switch(param3 - 1)
         {
            case 0:
               Alignment.leftAtIndex(param1,param2,param4,param5,param6);
               break;
            case 1:
               Alignment.centerAtIndex(param1,param2,param4,param5,param6,param7);
               break;
            case 3:
               Alignment.rightAtIndex(param1,param2,param4,param5,param6,param7);
               break;
            case 7:
               Alignment.justifyAtIndex(param1,param2,param4,param5,param6,param7);
         }
      }
      
      public static function left(param1:Array, param2:String, param3:Number, param4:Number) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = param1.length;
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            Alignment.leftAtIndex(param1[_loc5_],param2,param3,param4,_loc5_);
            _loc5_++;
         }
      }
      
      public static function leftAtIndex(param1:Object, param2:String, param3:Number, param4:Number, param5:int) : void
      {
         param1[param2] = param3 + param5 * param4;
      }
      
      public static function center(param1:Array, param2:String, param3:Number, param4:Number) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = param1.length;
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            Alignment.centerAtIndex(param1[_loc5_],param2,param3,param4,_loc5_,_loc6_);
            _loc5_++;
         }
      }
      
      public static function centerAtIndex(param1:Object, param2:String, param3:Number, param4:Number, param5:int, param6:uint) : void
      {
         param1[param2] = param3 - (param6 - 1) / 2 * param4 + param5 * param4;
      }
      
      public static function right(param1:Array, param2:String, param3:Number, param4:Number) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = param1.length;
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            Alignment.rightAtIndex(param1[_loc5_],param2,param3,param4,_loc5_,_loc6_);
            _loc5_++;
         }
      }
      
      public static function rightAtIndex(param1:Object, param2:String, param3:Number, param4:Number, param5:int, param6:uint) : void
      {
         param1[param2] = param3 - (param6 - 1) * param4 + param5 * param4;
      }
      
      public static function justify(param1:Array, param2:String, param3:Number, param4:Number) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = param1.length;
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            Alignment.justifyAtIndex(param1[_loc5_],param2,param3,param4,_loc5_,_loc6_);
            _loc5_++;
         }
      }
      
      public static function justifyAtIndex(param1:Object, param2:String, param3:Number, param4:Number, param5:int, param6:uint) : void
      {
         param1[param2] = param3 + param5 * ((param4 - param3) / (param6 - 1));
      }
   }
}

