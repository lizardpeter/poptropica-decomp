package game.data
{
   import engine.group.Group;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class ParamDataTypes
   {
      
      public static const CLASS:String = "class";
      
      public static const ENTITY:String = "entity";
      
      public static const STRING:String = "string";
      
      public static const INT:String = "int";
      
      public static const UINT:String = "uint";
      
      public static const NUMBER:String = "number";
      
      public static const BOOLEAN:String = "boolean";
      
      public static const POINT:String = "point";
      
      public static const COMPONENT:String = "component";
      
      public static const ARRAY:String = "array";
      
      public static const FUNCTION:String = "function";
      
      public static const SHELLAPI:String = "shellapi";
      
      public static const OBJECT:String = "*";
      
      public function ParamDataTypes()
      {
         super();
      }
      
      public static function convertParams(param1:ParamList, param2:Group, param3:Dictionary = null) : ParamList
      {
         var _loc8_:int = 0;
         var _loc7_:ParamData = null;
         var _loc5_:String = null;
         var _loc9_:Array = null;
         var _loc4_:Array = null;
         var _loc6_:ParamList = param1.clone();
         _loc8_ = 0;
         for(; _loc8_ < _loc6_.length; _loc8_++)
         {
            _loc7_ = _loc6_.getParamByIndex(_loc8_);
            if(!_loc7_.type)
            {
               continue;
            }
            _loc5_ = DataUtils.getString(_loc7_.value);
            if(_loc5_.indexOf("[") == 0 && _loc5_.indexOf("]") == _loc5_.length - 1)
            {
               _loc5_ = _loc5_.substr(1,_loc5_.length - 2);
               if(param3 && param3[_loc5_])
               {
                  _loc7_.value = param3[_loc5_];
                  continue;
               }
            }
            switch(_loc7_.type)
            {
               case "class":
                  _loc7_.value = ClassUtils.getClassByName(_loc7_.value);
                  break;
               case "entity":
                  _loc7_.value = param2.getEntityById(_loc5_);
                  break;
               case "string":
                  _loc7_.value = DataUtils.getString(_loc7_.value);
                  break;
               case "int":
                  _loc7_.value = int(DataUtils.getNumber(_loc7_.value));
                  break;
               case "uint":
                  _loc7_.value = DataUtils.getUint(_loc7_.value);
                  break;
               case "number":
                  _loc7_.value = DataUtils.getNumber(_loc7_.value);
                  break;
               case "boolean":
                  _loc7_.value = DataUtils.getBoolean(_loc7_.value);
                  break;
               case "point":
                  _loc9_ = DataUtils.getArray(_loc7_.value);
                  _loc7_.value = new Point(DataUtils.getNumber(_loc9_[0]),DataUtils.getNumber(_loc9_[1]));
                  break;
               case "array":
                  _loc7_.value = DataUtils.getArray(_loc7_.value);
                  break;
               case "component":
                  _loc4_ = DataUtils.getArray(_loc7_.value);
                  _loc7_.value = param2.getEntityById(_loc4_[0]).get(ClassUtils.getClassByName(_loc4_[1]));
                  break;
               case "shellapi":
                  _loc7_.value = param2.shellApi;
                  break;
               case "*":
                  break;
               default:
                  trace("TYPE: " + _loc7_.type);
            }
         }
         return _loc6_;
      }
   }
}

