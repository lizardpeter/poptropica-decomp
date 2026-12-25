package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import engine.managers.FileManager;
   import game.util.DataUtils;
   
   public class SetupManifestCheck extends ShellStep
   {
      
      public function SetupManifestCheck()
      {
         super();
         stepDescription = "Loading file manifests";
      }
      
      override protected function build() : void
      {
         if(AppConfig.verifyPathInManifest)
         {
            setupManifestValidation();
         }
         else
         {
            this.built();
         }
      }
      
      protected function setupManifestValidation() : void
      {
         var _loc1_:FileManager = shellApi.fileManager;
         _loc1_.addManifestChecker();
         _loc1_.manifestCheckManager.manifest_exclusions = new Array("mobileAssets.txt","data/dlc");
         _loc1_.loadFile(_loc1_.dataPrefix + this.gameConfigPath,loadManifests);
      }
      
      protected function loadManifests(param1:XML) : void
      {
         var _loc2_:FileManager = null;
         if(param1 != null)
         {
            _loc2_ = FileManager(this.shellApi.getManager(FileManager));
            _loc2_.manifestCheckManager.manifests_global = new Array("start","hub","map");
            _loc2_.manifestCheckManager.loadManifests(DataUtils.getArray(param1.islands),DataUtils.getArray(param1.bundles),this.built);
         }
         else
         {
            trace("SetupManifestCheck Step :: loadManifests : gameXml failed to load.");
         }
      }
      
      protected function get gameConfigPath() : String
      {
         var _loc1_:String = AppConfig.mobile ? "mobile" : "browser";
         return "game/" + _loc1_ + "/game.xml";
      }
   }
}

