package game.ui.hud
{
   import flash.display.DisplayObjectContainer;
   
   public class FTUEAdsHud extends HudPopBrowser
   {
      
      public function FTUEAdsHud(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override protected function goToHome() : void
      {
         shellApi.loadScene(shellApi.sceneManager.gameData.homeClass);
      }
   }
}

