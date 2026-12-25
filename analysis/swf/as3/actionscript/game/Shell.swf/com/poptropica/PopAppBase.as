package com.poptropica
{
   import flash.display.Sprite;
   
   public class PopAppBase extends Sprite
   {
      
      public static const assetHostTest:String = "http://www.poptropica.com/game/";
      
      public static const assetHostPrd:String = "http://static.poptropica.com/game/";
      
      public static const allowOverwrite:Boolean = true;
      
      public static const appVersionNumber:String = "2.26.0.0";
      
      public static const kernelVersionNumber:String = "poptropicore-0226";
      
      public static const appBuildInfo:String = "1736 r117308 Fri Aug 05 15:05:16 UTC 2016";
      
      public static const isProductionBuild:Boolean = true;
      
      public static const isDebugBuild:Boolean = false;
      
      public static const iapOn:Boolean = true;
      
      public static const isAdsActive:Boolean = true;
      
      public function PopAppBase()
      {
         super();
      }
      
      protected function preBuild() : void
      {
         updateDebugFlag();
         updateAdsActiveFlag();
         writeProductionFlag();
         setVersioning();
         updateAssetHost();
      }
      
      protected function writeProductionFlag() : void
      {
         trace(this," ::writeProductionFlag() sets PlatformUtils.production to",true);
         AppConfig.production = true;
      }
      
      private function setVersioning() : void
      {
         AppConfig.appVersionString = "2.26.0.0";
         AppConfig.zipfilesVersion = "2.26.0.0";
         AppConfig.appVersionString = "2.26.0.0 1736 r117308 Fri Aug 05 15:05:16 UTC 2016 <poptropicore-0226>";
      }
      
      protected function updateDebugFlag() : void
      {
         trace("PopAppBase::updateDebugFlag() sets debug to",false);
         AppConfig.debug = false;
         if(!AppConfig.debug)
         {
            AppConfig.forceMobile = false;
            AppConfig.forceBrowser = false;
            AppConfig.ignoreDLC = false;
            AppConfig.verifyPathInManifest = false;
            AppConfig.resetData = false;
         }
         AppConfig.logLevel = 10;
      }
      
      protected function updateAdsActiveFlag() : void
      {
         trace("PopAppBase :: updateAdsActiveFlag() : sets adsActive to",true);
         AppConfig.adsActive = true;
         if(!AppConfig.adsActive)
         {
            AppConfig.adsFromCMS = false;
         }
         else if(!AppConfig.forceBrowser && !AppConfig.forceMobile)
         {
            AppConfig.adsFromCMS = true;
         }
      }
      
      protected function updateAssetHost() : void
      {
         AppConfig.assetHost = AppConfig.production ? "http://static.poptropica.com/game/" : "http://www.poptropica.com/game/";
      }
      
      protected function postBuild(shell:Shell) : void
      {
         setConsoleVersionString(shell);
      }
      
      protected function setConsoleVersionString(shell:Shell) : void
      {
         if(shell.shellApi.devTools && shell.shellApi.devTools.console)
         {
            shell.shellApi.devTools.console.versionString = AppConfig.appVersionString;
         }
      }
   }
}

