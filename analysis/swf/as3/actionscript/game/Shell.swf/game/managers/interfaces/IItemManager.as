package game.managers.interfaces
{
   import flash.utils.Dictionary;
   import game.data.ui.card.CardSet;
   
   public interface IItemManager
   {
      
      function checkHas(param1:String, param2:String) : Boolean;
      
      function getMakeSet(param1:String, param2:Boolean = false) : CardSet;
      
      function getSets() : Vector.<CardSet>;
      
      function showItem(param1:String, param2:String, param3:Function = null) : void;
      
      function reset(param1:String = null, param2:Boolean = true) : void;
      
      function remove(param1:String, param2:String) : Boolean;
      
      function getItem(param1:*, param2:String = null, param3:Boolean = false, param4:Function = null) : Boolean;
      
      function restoreSets(param1:Dictionary, param2:String = null) : void;
      
      function get cardGroupClass() : Class;
      
      function set cardGroupClass(param1:Class) : void;
      
      function get validCurrentItems() : Vector.<String>;
      
      function set validCurrentItems(param1:Vector.<String>) : void;
   }
}

