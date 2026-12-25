package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   
   public class LoadFiles extends CommandStep
   {
      
      private var _files:Array;
      
      private var _shellApi:ShellApi;
      
      public function LoadFiles(param1:Array, param2:ShellApi)
      {
         super();
         _files = param1;
         _shellApi = param2;
      }
      
      override public function execute() : void
      {
         _shellApi.loadFiles(_files,super.complete);
      }
   }
}

