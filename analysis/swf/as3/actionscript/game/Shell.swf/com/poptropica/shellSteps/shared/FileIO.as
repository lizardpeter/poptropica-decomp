package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import engine.managers.FileManager;
   import game.util.ProxyUtils;
   
   public class FileIO extends ShellStep
   {
      
      public function FileIO()
      {
         super();
      }
      
      override protected function build() : void
      {
         createFileManager();
         this.built();
      }
      
      protected function createFileManager() : FileManager
      {
         var _loc1_:FileManager = FileManager(this.shellApi.addManager(new FileManager()));
         _loc1_.contentPrefix = getContentPrefix();
         _loc1_.assetPrefix = _loc1_.contentPrefix + "assets/";
         _loc1_.dataPrefix = _loc1_.contentPrefix + "data/";
         _loc1_.ioError.add(handleIOError);
         return _loc1_;
      }
      
      protected function getContentPrefix() : String
      {
         return "";
      }
      
      protected function handleIOError(param1:String = "", param2:String = "") : void
      {
         shellApi.track("MissingAsset",param1,param2);
         trace("FileManager :: IO Error : " + param1 + " : " + param2);
         if(AppConfig.debug)
         {
            if(ProxyUtils.isTestServer(shell.loaderInfo.url))
            {
               if(!AppConfig.suppressLoadErrorMessages)
               {
                  shellApi.logError(param1 + " : " + param2);
               }
            }
         }
      }
   }
}

