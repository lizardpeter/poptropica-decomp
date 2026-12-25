package game.data.character
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class CharacterSceneData
   {
      
      public var charId:String;
      
      public var isBitmap:Boolean = false;
      
      public var charDatasByEvent:Dictionary;
      
      public var addToolTip:Boolean = false;
      
      public function CharacterSceneData(param1:String = "", param2:Boolean = false)
      {
         super();
         if(DataUtils.validString(param1))
         {
            this.charId = param1;
         }
         this.isBitmap = param2;
         charDatasByEvent = new Dictionary();
      }
      
      public function addCharData(param1:CharacterData) : void
      {
         charDatasByEvent[param1.event] = param1;
      }
      
      public function getCharData(param1:String) : CharacterData
      {
         return charDatasByEvent[param1];
      }
      
      public function fillAllByEvent(param1:String) : void
      {
         var _loc3_:CharacterData = charDatasByEvent[param1];
         if(_loc3_)
         {
            for each(var _loc2_:CharacterData in charDatasByEvent)
            {
               if(_loc2_.event != param1)
               {
                  _loc2_.fillData(_loc3_);
               }
            }
         }
      }
      
      public function setType(param1:String) : void
      {
         for each(var _loc2_:CharacterData in charDatasByEvent)
         {
            _loc2_.type = param1;
         }
      }
   }
}

