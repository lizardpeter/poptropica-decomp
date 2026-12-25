package game.data
{
   public class ParamList
   {
      
      public var params:Vector.<ParamData>;
      
      public function ParamList(param1:XML = null, param2:String = "param")
      {
         super();
         params = new Vector.<ParamData>();
         if(param1 != null)
         {
            parse(param1,param2);
         }
      }
      
      public function parse(param1:XML, param2:String = "param") : void
      {
         var _loc3_:XMLList = null;
         var _loc4_:int = 0;
         if(param1.hasOwnProperty(param2))
         {
            _loc3_ = param1.elements(param2);
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length())
            {
               params.push(new ParamData(XML(_loc3_[_loc4_])));
               _loc4_++;
            }
         }
      }
      
      public function push(param1:ParamData) : void
      {
         params.push(param1);
      }
      
      public function addParam(param1:String = "", param2:* = null) : void
      {
         var _loc3_:ParamData = new ParamData();
         _loc3_.id = param1;
         _loc3_.value = param2;
         params.push(_loc3_);
      }
      
      public function byId(param1:String) : *
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < params.length)
         {
            if(params[_loc2_].id == param1)
            {
               return params[_loc2_].value;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function byIndex(param1:int) : *
      {
         if(param1 >= 0 && param1 < params.length)
         {
            return params[param1].value;
         }
         return null;
      }
      
      public function getParamId(param1:String) : ParamData
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < params.length)
         {
            if(params[_loc2_].id == param1)
            {
               return params[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getParamByIndex(param1:int) : ParamData
      {
         if(param1 >= 0 && param1 < params.length)
         {
            return params[param1];
         }
         return null;
      }
      
      public function removeParamId(param1:String) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < params.length)
         {
            if(params[_loc2_].id == param1)
            {
               params.splice(_loc2_,1);
            }
            _loc2_++;
         }
      }
      
      public function removeParamByIndex(param1:int) : void
      {
         if(param1 >= 0 && param1 < params.length)
         {
            params.splice(param1,1);
         }
      }
      
      public function removeParam(param1:ParamData) : void
      {
         var _loc2_:int = params.indexOf(param1);
         if(_loc2_ != -1)
         {
            params.splice(_loc2_,1);
         }
      }
      
      public function addArray(param1:Array) : void
      {
         var _loc2_:ParamData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = new ParamData();
            _loc2_.value = param1[_loc3_];
            _loc3_++;
         }
      }
      
      public function convertToArray() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 0;
         while(_loc2_ < params.length)
         {
            _loc1_.push(params[_loc2_].value);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get length() : int
      {
         return params.length;
      }
      
      public function duplicate() : ParamList
      {
         var _loc1_:ParamList = new ParamList(null);
         _loc1_.params = params.concat();
         return _loc1_;
      }
      
      public function clone() : ParamList
      {
         var _loc3_:ParamData = null;
         var _loc2_:ParamList = new ParamList(null);
         for each(var _loc1_:ParamData in params)
         {
            _loc3_ = _loc1_.clone();
            _loc2_.params.push(_loc3_);
         }
         return _loc2_;
      }
   }
}

