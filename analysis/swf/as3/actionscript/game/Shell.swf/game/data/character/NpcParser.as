package game.data.character
{
   import flash.utils.Dictionary;
   
   public class NpcParser
   {
      
      private var _charDataParser:CharacterDataParser;
      
      public function NpcParser()
      {
         super();
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc3_:CharacterData = null;
         var _loc4_:uint = 0;
         var _loc5_:Dictionary = new Dictionary();
         var _loc2_:XMLList = param1.children();
         if(!_charDataParser)
         {
            _charDataParser = new CharacterDataParser();
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length())
         {
            _loc3_ = _charDataParser.parse(_loc2_[_loc4_]);
            if(_loc5_[_loc3_.id] == null)
            {
               _loc5_[_loc3_.id] = new CharacterSceneData(_loc3_.id);
            }
            CharacterSceneData(_loc5_[_loc3_.id]).addCharData(_loc3_);
            _loc4_++;
         }
         for each(var _loc6_:CharacterSceneData in _loc5_)
         {
            _loc6_.fillAllByEvent("default");
         }
         return _loc5_;
      }
   }
}

