package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import engine.managers.FileManager;
   import game.data.game.GameData;
   import game.data.game.GameParser;
   import game.managers.SceneManager;
   import game.util.ClassUtils;
   
   public class ConfigureGame extends ShellStep
   {
      
      protected var gameFilePrefix:String = "";
      
      protected var toolTipPath:String = "ui/toolTip.xml";
      
      protected var stylesPath:String = "style/styles.xml";
      
      public function ConfigureGame()
      {
         super();
         stepDescription = "Configuring game";
      }
      
      override protected function build() : void
      {
         var _loc2_:FileManager = FileManager(this.shellApi.getManager(FileManager));
         var _loc1_:String = _loc2_.dataPrefix + this.gameConfigPath;
         trace("ConfigureGame Step :: loading game config file at: " + _loc1_);
         _loc2_.loadFiles([_loc1_,_loc2_.dataPrefix + toolTipPath,_loc2_.contentPrefix + stylesPath],configureGame);
      }
      
      protected function configureGame() : void
      {
         var _loc2_:FileManager = FileManager(this.shellApi.getManager(FileManager));
         var _loc1_:XML = _loc2_.getFile(_loc2_.dataPrefix + this.gameConfigPath);
         var _loc3_:GameData = new GameParser().parse(_loc1_);
         try
         {
            if(_loc1_.sceneClass.length())
            {
               _loc3_.homeClass = ClassUtils.getClassByName(_loc1_.sceneClass.(@id == "home"));
               _loc3_.mapClass = ClassUtils.getClassByName(_loc1_.sceneClass.(@id == "map"));
               _loc3_.storeClass = ClassUtils.getClassByName(_loc1_.sceneClass.(@id == "store"));
               if(!_loc3_.homeClass)
               {
                  trace(this," :: Error : unable to define homeClass:",_loc1_.sceneClass.(@id == "home"));
               }
               if(!_loc3_.mapClass)
               {
                  trace(this," :: Error : unable to define mapClass:",_loc1_.sceneClass.(@id == "map"));
               }
               if(!_loc3_.storeClass)
               {
                  trace(this," :: Error : unable to define storeClass:",_loc1_.sceneClass.(@id == "store"));
               }
            }
         }
         catch(error:Error)
         {
            trace(this," :: Error : undable to define class, error: ",error.message);
         }
         var _loc4_:SceneManager = this.shellApi.addManager(new SceneManager()) as SceneManager;
         _loc4_.gameData = _loc3_;
         built();
      }
      
      protected function get gameConfigPath() : String
      {
         var _loc1_:String = AppConfig.mobile ? "mobile" : "browser";
         return "game/" + _loc1_ + "/game.xml";
      }
   }
}

