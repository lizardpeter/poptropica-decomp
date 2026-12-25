package game.managers.interfaces
{
   import game.data.game.GameData;
   
   public interface IIslandManager
   {
      
      function loadScene(param1:*, param2:Number = NaN, param3:Number = NaN, param4:String = null, param5:Number = NaN, param6:Number = NaN, param7:Function = null) : void;
      
      function loadAndSetupDataForIsland(param1:String, param2:Function = null, param3:Function = null) : void;
      
      function get gameData() : GameData;
      
      function get hudGroupClass() : Class;
      
      function set hudGroupClass(param1:Class) : void;
      
      function get doorGroupClass() : Class;
      
      function set doorGroupClass(param1:Class) : void;
   }
}

