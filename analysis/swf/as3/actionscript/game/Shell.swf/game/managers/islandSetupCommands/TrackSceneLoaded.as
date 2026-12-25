package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import flash.utils.getTimer;
   import game.util.PlatformUtils;
   
   public class TrackSceneLoaded extends CommandStep
   {
      
      private var _timeEnteredScene:Number;
      
      private var _shellApi:ShellApi;
      
      public function TrackSceneLoaded(param1:Number, param2:ShellApi)
      {
         super();
         _timeEnteredScene = param1;
         _shellApi = param2;
      }
      
      override public function execute() : void
      {
         if(!PlatformUtils.inBrowser)
         {
            _shellApi.track("LoadingDuration",_shellApi.sceneName,_shellApi.island,null,"LoadingDuration",getTimer() - _timeEnteredScene);
         }
         _shellApi.track("SceneLoaded",_shellApi.islandName,_shellApi.sceneName);
         _shellApi.trackPageView();
         super.complete();
      }
   }
}

