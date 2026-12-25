package com.poptropica.shellSteps.shared
{
   import ash.core.Engine;
   import com.poptropica.AppConfig;
   import engine.managers.GroupManager;
   import game.managers.ScreenManager;
   
   public class CreateCoreManagers extends ShellStep
   {
      
      public function CreateCoreManagers()
      {
         super();
      }
      
      override protected function build() : void
      {
         AppConfig.applicationUrl = shell.root.loaderInfo.url;
         trace("ShellStep : CreateCoreManagers : appplication url is: " + AppConfig.applicationUrl);
         var _loc2_:Engine = new Engine();
         shellApi.injector.map(Engine).toValue(_loc2_);
         var _loc3_:GroupManager = GroupManager(this.shellApi.addManager(new GroupManager(_loc2_)));
         shellApi.injector.map(GroupManager).toValue(_loc3_);
         var _loc1_:ScreenManager = ScreenManager(this.shellApi.addManager(new ScreenManager(this.shell.stage)));
         shellApi.injector.map(ScreenManager).toValue(_loc1_);
         built();
      }
   }
}

