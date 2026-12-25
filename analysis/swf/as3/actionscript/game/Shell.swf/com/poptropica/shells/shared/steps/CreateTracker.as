package com.poptropica.shells.shared.steps
{
   import com.poptropica.AppConfig;
   import game.proxy.ITrackingManager;
   import game.proxy.TrackingManager;
   import game.util.PlatformUtils;
   
   public class CreateTracker extends ShellStep
   {
      
      public function CreateTracker()
      {
         super();
         stepDescription = "Creating tracker";
      }
      
      override protected function build() : void
      {
         shellApi.addManager(new TrackingManager(),ITrackingManager);
         shellApi.errorLogger.init(shellApi.siteProxy.gameHost,shellApi.profileManager.active.login,PlatformUtils.platformDescription,AppConfig.appVersionString);
         built();
      }
   }
}

