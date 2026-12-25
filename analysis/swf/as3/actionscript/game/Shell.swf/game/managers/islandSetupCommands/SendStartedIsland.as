package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import game.data.game.GameData;
   import game.data.profile.ProfileData;
   import game.proxy.DataStoreRequest;
   import game.util.PlatformUtils;
   
   public class SendStartedIsland extends CommandStep
   {
      
      private var _profileData:ProfileData;
      
      private var _island:String;
      
      private var _shellApi:ShellApi;
      
      private var _gameData:GameData;
      
      public function SendStartedIsland(profileData:ProfileData, island:String, shellApi:ShellApi, gameData:GameData)
      {
         super();
         _profileData = profileData;
         _island = island;
         _shellApi = shellApi;
         _gameData = gameData;
      }
      
      override public function execute() : void
      {
         var couldCompleteIslandStart:Boolean = false;
         if(_gameData.islands.indexOf(_island) > -1)
         {
            couldCompleteIslandStart = _shellApi.completeEvent("started",_island);
            if(couldCompleteIslandStart)
            {
               if(!_profileData.isGuest && PlatformUtils.inBrowser)
               {
                  _shellApi.siteProxy.store(DataStoreRequest.islandStartStorageRequest(_island));
               }
            }
         }
         super.complete();
      }
   }
}

