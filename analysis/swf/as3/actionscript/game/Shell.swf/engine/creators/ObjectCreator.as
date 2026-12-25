package engine.creators
{
   import flash.utils.getDefinitionByName;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public final class ObjectCreator
   {
      
      public function ObjectCreator()
      {
         super();
         throw new Error("ObjectCreator is a static class. Do not instantiate.");
      }
      
      public static function createAll(param1:XML) : Array
      {
         var _loc5_:* = undefined;
         var _loc2_:Array = [];
         var _loc3_:XMLList = param1.children();
         for each(var _loc4_:XML in _loc3_)
         {
            _loc5_ = ObjectCreator.create(_loc4_);
            if(_loc5_)
            {
               _loc2_[_loc2_.length] = _loc5_;
            }
         }
         return _loc2_;
      }
      
      public static function create(param1:XML, param2:* = null) : *
      {
         var _loc3_:* = ObjectCreator.parseConstructorXML(param1,param2);
         if(_loc3_)
         {
            ObjectCreator.parsePropertiesXML(param1,_loc3_);
         }
         return _loc3_;
      }
      
      public static function parseConstructorXML(param1:XML, param2:* = null) : *
      {
         var _loc6_:* = undefined;
         var _loc4_:Class = null;
         var _loc3_:XMLList = null;
         var _loc5_:Array = null;
         if(!DataUtils.getBoolean(param1.attribute("constructed")))
         {
            _loc4_ = ClassUtils.getClassByName(param1.attribute("class"));
            if(!_loc4_)
            {
               trace("ObjectCreator :: parseConstructorXML() ::",param1.attribute("class") + " is not a valid class name, or it hasn\'t been added to the manifest!");
               return null;
            }
            if(param1.constructor)
            {
               _loc3_ = param1.constructor.children();
               if(_loc3_.length())
               {
                  _loc5_ = ObjectCreator.getProperties(_loc3_,param2);
                  _loc6_ = ObjectCreator.construct(_loc4_,_loc5_);
               }
            }
            if(!_loc6_)
            {
               _loc6_ = new _loc4_();
            }
         }
         else if(param2)
         {
            _loc6_ = param2[param1.name()];
         }
         return _loc6_;
      }
      
      public static function parsePropertiesXML(param1:XML, param2:*) : void
      {
         var _loc3_:XMLList = null;
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         if(param1.properties)
         {
            _loc3_ = param1.properties.children();
            if(_loc3_.length())
            {
               _loc7_ = ObjectCreator.getProperties(_loc3_,param2);
               _loc4_ = int(_loc7_.length);
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  _loc6_ = _loc3_[_loc5_];
                  if(DataUtils.getBoolean(_loc6_.attribute("function")))
                  {
                     param2[_loc6_.name()].apply(null,_loc7_[_loc5_]);
                  }
                  else if(!DataUtils.getBoolean(_loc6_.attribute("constructed")))
                  {
                     param2[DataUtils.castToType(_loc6_.name())] = _loc7_[_loc5_];
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      private static function getProperties(param1:XMLList, param2:* = null) : Array
      {
         var _loc4_:Array = [];
         for each(var _loc3_:XML in param1)
         {
            if(_loc3_.attribute("class").length())
            {
               _loc4_.push(ObjectCreator.create(_loc3_,param2));
            }
            else if(DataUtils.getBoolean(_loc3_.attribute("function")))
            {
               _loc4_.push(ObjectCreator.getProperties(_loc3_.constructor.children()));
            }
            else
            {
               _loc4_.push(DataUtils.castToType(_loc3_));
            }
         }
         return _loc4_;
      }
      
      public static function construct(param1:Class, param2:Array = null) : *
      {
         try
         {
            if(!param2)
            {
               return new param1();
            }
            switch(int(param2.length))
            {
               case 0:
                  return new param1();
               case 1:
                  return new param1(param2[0]);
               case 2:
                  return new param1(param2[0],param2[1]);
               case 3:
                  return new param1(param2[0],param2[1],param2[2]);
               case 4:
                  return new param1(param2[0],param2[1],param2[2],param2[3]);
               case 5:
                  return new param1(param2[0],param2[1],param2[2],param2[3],param2[4]);
               case 6:
                  return new param1(param2[0],param2[1],param2[2],param2[3],param2[4],param2[5]);
               case 7:
                  return new param1(param2[0],param2[1],param2[2],param2[3],param2[4],param2[5],param2[6]);
               case 8:
                  return new param1(param2[0],param2[1],param2[2],param2[3],param2[4],param2[5],param2[6],param2[7]);
               case 9:
                  return new param1(param2[0],param2[1],param2[2],param2[3],param2[4],param2[5],param2[6],param2[7],param2[8]);
               case 10:
                  return new param1(param2[0],param2[1],param2[2],param2[3],param2[4],param2[5],param2[6],param2[7],param2[8],param2[9]);
               default:
                  throw new Error("ObjectCreator.construct() :: Properties cannot exceed a limit of 10.");
            }
         }
         catch(error:Error)
         {
            trace("ObjectCreator.construct() :: A Class of",param1,"can\'t accept these properties [",param2,"].");
         }
      }
   }
}

