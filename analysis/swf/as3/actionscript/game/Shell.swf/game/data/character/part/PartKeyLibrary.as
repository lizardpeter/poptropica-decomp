package game.data.character.part
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class PartKeyLibrary
   {
      
      private var _partKeys:Dictionary;
      
      public function PartKeyLibrary()
      {
         super();
         _partKeys = new Dictionary();
      }
      
      public function checkForLabel(param1:String, param2:*) : *
      {
         var _loc4_:String = null;
         var _loc3_:Number = param2;
         if(isNaN(_loc3_))
         {
            return param2;
         }
         _loc4_ = getLabelByIndex(param1,_loc3_);
         if(DataUtils.validString(_loc4_))
         {
            _loc4_ = _loc4_.toLowerCase();
            trace(" PartKeyLibrary : checkForLabel : value " + _loc3_ + " converted to " + _loc4_);
            return _loc4_;
         }
         return param2;
      }
      
      public function getLabelByIndex(param1:String, param2:int) : String
      {
         var _loc3_:Dictionary = _partKeys[param1];
         if(_loc3_)
         {
            return _loc3_[param2];
         }
         trace("Error :: PartKeyLibrary :: getLabel :: Key Dictionary for part type " + param1 + " does not exist.");
         return "";
      }
      
      public function addKeySet(param1:String, param2:XML) : void
      {
         var _loc5_:XML = null;
         var _loc9_:int = 0;
         var _loc7_:String = null;
         var _loc6_:int = 0;
         var _loc4_:Dictionary = new Dictionary();
         _partKeys[param1] = _loc4_;
         var _loc8_:XMLList = param2.children();
         var _loc3_:int = _loc8_.length();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = _loc8_[_loc6_];
            _loc9_ = int(_loc5_.attribute("frame"));
            _loc7_ = DataUtils.getString(_loc5_);
            _loc4_[_loc9_] = _loc7_;
            _loc6_++;
         }
      }
   }
}

