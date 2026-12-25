package game.data.scene
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class TemplateGroupParser
   {
      
      public function TemplateGroupParser()
      {
         super();
      }
      
      public function parse(param1:XML, param2:String = "") : Dictionary
      {
         var _loc5_:XMLList = null;
         var _loc9_:String = null;
         var _loc7_:Vector.<String> = undefined;
         var _loc4_:XML = null;
         var _loc11_:XML = null;
         var _loc8_:uint = 0;
         var _loc10_:uint = 0;
         var _loc6_:Dictionary = new Dictionary();
         var _loc3_:XMLList = param1.children();
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length())
         {
            _loc4_ = _loc3_[_loc8_];
            _loc5_ = _loc4_.children();
            _loc9_ = _loc4_.attribute("id");
            _loc7_ = new Vector.<String>();
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length())
            {
               _loc11_ = _loc5_[_loc10_];
               _loc7_.push(DataUtils.getString(_loc11_.valueOf()));
               _loc10_++;
            }
            _loc6_[_loc9_] = _loc7_;
            _loc8_++;
         }
         return _loc6_;
      }
   }
}

