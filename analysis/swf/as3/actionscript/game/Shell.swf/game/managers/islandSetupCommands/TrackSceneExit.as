package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import flash.utils.getTimer;
   import game.util.ProxyUtils;
   
   public class TrackSceneExit extends CommandStep
   {
      
      private var _newScene:*;
      
      private var _timeEnteredScene:Number;
      
      private var _shellApi:ShellApi;
      
      public function TrackSceneExit(param1:*, param2:Number, param3:ShellApi)
      {
         super();
         _newScene = param1;
         _timeEnteredScene = param2;
         _shellApi = param3;
      }
      
      override public function execute() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = _shellApi.island;
         var _loc4_:String = ProxyUtils.getIslandFromScene(_newScene);
         var _loc1_:String = ProxyUtils.convertSceneToServerFormat(_newScene);
         _loc1_ = _loc1_.substr(0,1).toUpperCase() + _loc1_.substr(1);
         if(_loc2_ != null && (_shellApi.sceneName != _loc1_ || _loc2_ != _loc4_))
         {
            _loc3_ = Math.round((getTimer() - _timeEnteredScene) / 1000);
            _shellApi.track("TimeSpentInScene",null,null,null,"TimeSpent",_loc3_);
         }
         super.complete();
      }
   }
}

