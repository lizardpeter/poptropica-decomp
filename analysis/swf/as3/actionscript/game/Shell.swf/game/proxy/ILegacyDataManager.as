package game.proxy
{
   import flash.utils.Dictionary;
   import game.data.character.LookData;
   
   public interface ILegacyDataManager
   {
      
      function savePlayerLook(param1:LookData, param2:Function = null) : void;
      
      function getUserField(param1:String) : *;
      
      function getUserFields(param1:Array) : Dictionary;
      
      function setUserField(param1:String, param2:*) : void;
   }
}

