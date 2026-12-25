package game.util
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import org.as3commons.collections.utils.ArrayUtils;
   
   public class DataUtils
   {
      
      public function DataUtils()
      {
         super();
      }
      
      public static function getBoolean(param1:String) : Boolean
      {
         if(param1 == "true")
         {
            return true;
         }
         return false;
      }
      
      public static function getNumber(param1:String) : Number
      {
         if(isNull(param1))
         {
            return NaN;
         }
         return Number(param1);
      }
      
      public static function getPoint(param1:*) : Point
      {
         if(param1 is XMLList)
         {
            param1 = param1[0];
         }
         var _loc2_:Point = new Point(0,0);
         if(param1 != null)
         {
            if(!isNull(param1.x))
            {
               _loc2_.x = param1.x;
            }
            if(!isNull(param1.y))
            {
               _loc2_.y = param1.y;
            }
         }
         return _loc2_;
      }
      
      public static function getArray(param1:String) : Array
      {
         if(isNull(param1))
         {
            return [];
         }
         param1 = removeWhiteSpace(param1);
         return param1.split(",");
      }
      
      public static function getUint(param1:String) : uint
      {
         if(isNull(param1))
         {
            return 0;
         }
         return uint(param1);
      }
      
      public static function getString(param1:String) : String
      {
         if(isNull(param1))
         {
            return null;
         }
         return param1;
      }
      
      public static function getNonNullString(param1:String) : String
      {
         if(isNull(param1))
         {
            return "";
         }
         return param1;
      }
      
      public static function getProp(param1:Object, param2:String) : *
      {
         var _loc3_:* = null;
         if(param1.hasOwnProperty(param2))
         {
            _loc3_ = param1[param2];
         }
         return _loc3_;
      }
      
      public static function isNull(param1:*) : Boolean
      {
         if(param1 == null)
         {
            return true;
         }
         if(param1.hasOwnProperty("length"))
         {
            if(param1.length == 0)
            {
               return true;
            }
         }
         if(typeof param1 is String)
         {
            if(removeWhiteSpace(param1) == "" || param1 == "undefined" || param1 == "NaN")
            {
               return true;
            }
         }
         return false;
      }
      
      public static function useNumber(param1:String, param2:Number) : Number
      {
         var _loc3_:Number = getNumber(param1);
         if(isNaN(_loc3_))
         {
            _loc3_ = param2;
         }
         return _loc3_;
      }
      
      public static function useString(param1:String, param2:String) : String
      {
         var _loc3_:String = getString(param1);
         if(isNull(_loc3_))
         {
            _loc3_ = param2;
         }
         return _loc3_;
      }
      
      public static function useArray(param1:String, param2:Array) : Array
      {
         var _loc3_:Array = getArray(param1);
         if(isNull(_loc3_))
         {
            _loc3_ = param2;
         }
         return _loc3_;
      }
      
      public static function useBoolean(param1:String, param2:Boolean) : Boolean
      {
         if(isNull(param1))
         {
            return param2;
         }
         return getBoolean(param1);
      }
      
      public static function isValidStringOrNumber(param1:*) : Boolean
      {
         if(DataUtils.validString(param1))
         {
            return true;
         }
         if(param1 is Number)
         {
            if(isNaN(param1))
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public static function validString(param1:*) : Boolean
      {
         if(param1 is String)
         {
            if(param1 == null)
            {
               return false;
            }
            if(param1 == "null")
            {
               return false;
            }
            if(param1 == "undefined")
            {
               return false;
            }
            if(param1 == "")
            {
               return false;
            }
            if(String(param1).length <= 0)
            {
               return false;
            }
            return true;
         }
         return false;
      }
      
      public static function fixXMLNewLines(param1:String) : String
      {
         return param1.split("\\n").join("\n");
      }
      
      public static function removeWhiteSpace(param1:String) : String
      {
         var _loc2_:RegExp = null;
         if(param1 != null)
         {
            _loc2_ = /[\s\r\n]*/gim;
            return param1.replace(_loc2_,"");
         }
         return "";
      }
      
      public static function castToType(param1:String) : *
      {
         if(param1 == "true")
         {
            return true;
         }
         if(param1 == "false")
         {
            return false;
         }
         if(!isNaN(Number(param1)))
         {
            return Number(param1);
         }
         return param1;
      }
      
      public static function mergeXMLAttributes(param1:XML, param2:XML, param3:* = null, param4:String = null) : XML
      {
         var _loc9_:XML = null;
         var _loc6_:XML = null;
         var _loc13_:XML = null;
         var _loc7_:XMLList = null;
         var _loc10_:* = null;
         if(param1 == null)
         {
            return param2;
         }
         if(param2 == null)
         {
            return param1;
         }
         var _loc8_:XMLList = param2.children();
         var _loc11_:XMLList = param1.children();
         var _loc12_:Boolean = true;
         for each(_loc9_ in _loc8_)
         {
            if(param3 != null && param4 != null)
            {
               for each(_loc6_ in _loc11_)
               {
                  if(_loc9_.attribute(param3) || typeof param3 == "object")
                  {
                     if(typeof param3 == "object")
                     {
                        for each(var _loc5_:XML in _loc6_.@*)
                        {
                           _loc10_.push(_loc5_.name());
                        }
                     }
                     if(typeof param3 == "string" && _loc9_.attribute(param3) == _loc6_.attribute(param3) || typeof param3 == "object" && org.as3commons.collections.utils.ArrayUtils.arraysMatch(_loc10_,param3))
                     {
                        if(param4 == "ignore")
                        {
                           _loc12_ = false;
                           break;
                        }
                        if(param4 == "combine")
                        {
                           _loc12_ = false;
                           _loc7_ = _loc9_.children();
                           for each(_loc13_ in _loc7_)
                           {
                              _loc6_.appendChild(_loc13_);
                           }
                           break;
                        }
                     }
                  }
               }
            }
            if(_loc12_)
            {
               param1.appendChild(_loc9_);
            }
         }
         return param1;
      }
      
      public static function mergeXML(param1:XML, param2:XML, param3:String = null) : XML
      {
         var _loc10_:XML = null;
         var _loc5_:XML = null;
         var _loc14_:XML = null;
         var _loc6_:XMLList = null;
         var _loc11_:Array = null;
         var _loc9_:Array = null;
         var _loc8_:XML = null;
         if(param1 == null)
         {
            return param2;
         }
         if(param2 == null)
         {
            return param1;
         }
         var _loc7_:XMLList = param2.children();
         var _loc12_:XMLList = param1.children();
         var _loc13_:Boolean = true;
         var _loc4_:Boolean = false;
         for each(_loc10_ in _loc7_)
         {
            _loc9_ = [];
            for each(_loc8_ in _loc10_.@*)
            {
               _loc9_.push(_loc8_.valueOf().toString());
            }
            for each(_loc5_ in _loc12_)
            {
               _loc4_ = false;
               _loc13_ = true;
               _loc11_ = [];
               for each(_loc8_ in _loc5_.@*)
               {
                  _loc11_.push(_loc8_.valueOf().toString());
               }
               if(org.as3commons.collections.utils.ArrayUtils.arraysMatch(_loc11_,_loc9_))
               {
                  _loc4_ = true;
               }
               if(_loc4_)
               {
                  if(param3 == "ignore")
                  {
                     _loc13_ = false;
                     break;
                  }
                  if(param3 == "combine")
                  {
                     _loc13_ = false;
                     _loc6_ = _loc10_.children();
                     for each(_loc14_ in _loc6_)
                     {
                        _loc5_.appendChild(_loc14_);
                     }
                     break;
                  }
               }
            }
            if(_loc13_)
            {
               param1.appendChild(_loc10_);
            }
         }
         return param1;
      }
      
      public static function toJSONString(param1:Object) : String
      {
         return JSON.stringify(param1);
      }
      
      public static function toPrunedJSONString(param1:Object) : String
      {
         var o:Object = param1;
         var pruneNulls:* = function(param1:*, param2:*):*
         {
            if(null == param2)
            {
               return undefined;
            }
            if(param2 is Number && isNaN(param2))
            {
               return undefined;
            }
            return param2;
         };
         return JSON.stringify(o,pruneNulls);
      }
      
      public static function anyOfTheseArgsIsANumber(... rest) : Boolean
      {
         var _loc2_:Number = NaN;
         var _loc3_:Boolean = false;
         while(rest.length)
         {
            _loc2_ = Number(rest.shift());
            _loc3_ = !isNaN(_loc2_);
            if(_loc3_)
            {
               return _loc3_;
            }
         }
         return _loc3_;
      }
      
      public static function allOfTheseArgsAreNumbers(... rest) : Boolean
      {
         while(rest.length)
         {
            if(isNaN(rest.shift()))
            {
               return false;
            }
         }
         return true;
      }
      
      public static function arrayFromObject(param1:Object) : Array
      {
         var _loc3_:Array = [];
         for(var _loc2_:String in param1)
         {
            _loc3_[_loc2_] = param1[_loc2_];
         }
         return _loc3_;
      }
      
      public static function getDictionaryLength(param1:Dictionary) : int
      {
         var _loc2_:int = 0;
         for(var _loc3_:Object in param1)
         {
            _loc2_++;
         }
         return _loc2_;
      }
      
      public static function isSimple(param1:Object) : Boolean
      {
         var _loc2_:String = typeof param1;
         switch(_loc2_)
         {
            case "number":
            case "string":
            case "boolean":
               break;
            case "object":
               return param1 is Date || param1 is Array;
            default:
               return false;
         }
         return true;
      }
   }
}

