package game.managers
{
   import engine.Manager;
   import engine.command.LinearCommandSequence;
   import flash.utils.getTimer;
   import game.data.game.GameData;
   import game.managers.interfaces.IIslandManager;
   import game.managers.islandSetupCommands.LoadFiles;
   import game.managers.islandSetupCommands.LoadScene;
   import game.managers.islandSetupCommands.PreloadIslandData;
   import game.managers.islandSetupCommands.RestoreFromProfile;
   import game.managers.islandSetupCommands.SetupIslandData;
   import game.managers.islandSetupCommands.StoreCurrentScene;
   import game.managers.islandSetupCommands.TrackSceneExit;
   import game.managers.islandSetupCommands.TrackSceneLoaded;
   import game.scene.template.DoorGroup;
   import game.ui.hud.Hud;
   import game.util.CharUtils;
   import game.util.ProxyUtils;
   import game.util.SceneUtil;
   
   public class IslandManager extends Manager implements IIslandManager
   {
      
      private var _gameData:GameData;
      
      public var _hudGroupClass:Class = Hud;
      
      public var _doorGroupClass:Class = DoorGroup;
      
      public function IslandManager()
      {
         super();
      }
      
      public function loadScene(param1:*, param2:Number = NaN, param3:Number = NaN, param4:String = null, param5:Number = NaN, param6:Number = NaN, param7:Function = null) : void
      {
         var _loc11_:String = ProxyUtils.getIslandFromScene(param1);
         var _loc10_:Boolean = _loc11_ != super.shellApi.island;
         var _loc9_:Number = getTimer();
         var _loc8_:LinearCommandSequence = new LinearCommandSequence();
         if(param7 == null)
         {
            param7 = onFailureDefault;
         }
         _loc8_.add(new TrackSceneExit(param1,_loc9_,super.shellApi));
         _loc8_.add(new PreloadIslandData(param1,super.shellApi,_gameData,_loc10_));
         _loc8_.add(new SetupIslandData(_loc11_,super.shellApi,_loc10_));
         _loc8_.add(new RestoreFromProfile(super.shellApi.profileManager.active,_loc11_,super.shellApi,_loc10_));
         _loc8_.add(new LoadScene(param1,param2,param3,param4,super.shellApi));
         _loc8_.add(new StoreCurrentScene(super.shellApi));
         _loc8_.add(new TrackSceneLoaded(_loc9_,super.shellApi));
         _loc8_.start();
      }
      
      protected function onFailureDefault(... rest) : void
      {
         if(shellApi.currentScene)
         {
            SceneUtil.lockInput(shellApi.currentScene,false,false);
         }
         if(shellApi.player)
         {
            CharUtils.lockControls(shellApi.player,false,false);
         }
      }
      
      public function loadAndSetupDataForIsland(param1:String, param2:Function = null, param3:Function = null) : void
      {
         var _loc6_:String = null;
         var _loc8_:Array = null;
         var _loc5_:LinearCommandSequence = null;
         var _loc7_:String = super.shellApi.dataPrefix + "scenes/" + param1;
         var _loc4_:String = _loc7_ + "/island.xml";
         if(super.shellApi.getFile(_loc4_) == null)
         {
            _loc6_ = _loc7_ + "/eventGroups.xml";
            _loc8_ = new Array(_loc4_,_loc6_);
            _loc5_ = new LinearCommandSequence();
            _loc5_.completed.addOnce(param2);
            _loc5_.add(new LoadFiles(_loc8_,super.shellApi));
            _loc5_.add(new SetupIslandData(param1,super.shellApi,true));
            _loc5_.start();
         }
         else if(Boolean(param2))
         {
            param2();
         }
      }
      
      public function get gameData() : GameData
      {
         return this._gameData;
      }
      
      public function set gameData(param1:GameData) : void
      {
         if(!_gameData)
         {
            _gameData = param1;
         }
      }
      
      public function get hudGroupClass() : Class
      {
         return _hudGroupClass;
      }
      
      public function set hudGroupClass(param1:Class) : void
      {
         _hudGroupClass = param1;
      }
      
      public function get doorGroupClass() : Class
      {
         return _doorGroupClass;
      }
      
      public function set doorGroupClass(param1:Class) : void
      {
         _doorGroupClass = param1;
      }
   }
}

