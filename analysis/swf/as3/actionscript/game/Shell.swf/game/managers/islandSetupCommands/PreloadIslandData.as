package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import game.data.game.GameData;
   import game.util.ProxyUtils;
   
   public class PreloadIslandData extends CommandStep
   {
      
      private var _shellApi:ShellApi;
      
      private var _nextScene:*;
      
      private var _gameData:GameData;
      
      private var _newIsland:Boolean;
      
      public function PreloadIslandData(param1:*, param2:ShellApi, param3:GameData, param4:Boolean = true)
      {
         super();
         _nextScene = param1;
         _shellApi = param2;
         _gameData = param3;
         _newIsland = param4;
      }
      
      override public function execute() : void
      {
         var _loc4_:String = null;
         var _loc6_:String = null;
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc5_:Array = [];
         var _loc7_:String = ProxyUtils.getIslandFromScene(_nextScene);
         var _loc3_:String = ProxyUtils.convertSceneToServerFormat(_nextScene);
         _loc3_ = _loc3_.substr(0,1).toUpperCase() + _loc3_.substr(1);
         _shellApi.island = _loc7_;
         _shellApi.sceneName = _loc3_;
         if(_newIsland && _loc7_ != "Custom".toLowerCase())
         {
            _loc4_ = _shellApi.preferredLanguage;
            _loc6_ = _shellApi.dataPrefix + "languages/" + _loc4_ + "/islands/" + _loc7_ + "/language.xml";
            _loc5_.push(_loc6_);
            if(_gameData.islands.indexOf(_loc7_) > -1 && "MegaFightingBots" != _loc3_)
            {
               _loc1_ = _shellApi.dataPrefix + "scenes/" + _shellApi.island + "/island.xml";
               _loc2_ = _shellApi.dataPrefix + "scenes/" + _shellApi.island + "/eventGroups.xml";
               _loc5_.push(_loc1_,_loc2_);
            }
            else
            {
               trace(this," :: WARNING : island:" + _loc7_ + " not in list of valid islands: " + _gameData.islands);
            }
            if(_loc5_.length > 0)
            {
               loadIslandData(_loc5_);
               return;
            }
         }
         super.complete();
      }
      
      private function loadIslandData(param1:Array) : void
      {
         _shellApi.loadFiles(param1,super.complete);
      }
   }
}

