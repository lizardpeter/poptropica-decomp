package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import engine.group.Scene;
   import game.util.ClassUtils;
   
   public class LoadScene extends CommandStep
   {
      
      private var _shellApi:ShellApi;
      
      private var _nextScene:*;
      
      private var _nextSceneX:Number;
      
      private var _nextSceneY:Number;
      
      private var _nextSceneDirection:String;
      
      public function LoadScene(param1:*, param2:Number, param3:Number, param4:String, param5:ShellApi)
      {
         super();
         _nextScene = param1;
         _nextSceneX = param2;
         _nextSceneY = param3;
         _nextSceneDirection = param4;
         _shellApi = param5;
      }
      
      override public function execute() : void
      {
         _shellApi.sceneManager.sceneLoaded.addOnce(handleSceneLoaded);
         _shellApi.sceneManager.loadScene(_nextScene,_nextSceneX,_nextSceneY,_nextSceneDirection);
      }
      
      private function handleSceneLoaded(param1:Scene) : void
      {
         var _loc2_:String = _nextScene is String ? _nextScene : ClassUtils.getNameByObject(_nextScene);
         if(_loc2_ == ClassUtils.getNameByObject(param1))
         {
            super.complete();
         }
         else
         {
            trace(this," :: WARNING :: handleSceneLoaded : returned scene is not same as nextScene, halting process");
            super.completeAll();
         }
      }
   }
}

