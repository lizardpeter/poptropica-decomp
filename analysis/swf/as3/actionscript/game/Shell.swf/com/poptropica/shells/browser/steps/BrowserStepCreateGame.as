package com.poptropica.shells.browser.steps
{
   import com.poptropica.shells.shared.steps.CreateGamePop;
   import game.managers.PhotoManager;
   import game.managers.browser.IslandManagerBrowser;
   import game.managers.interfaces.IIslandManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.DoorGroupPop;
   import game.ui.hud.HudPopBrowser;
   import game.util.ProxyUtils;
   
   public class BrowserStepCreateGame extends CreateGamePop
   {
      
      public function BrowserStepCreateGame()
      {
         super();
         stepDescription = "Creating game systems";
      }
      
      override protected function build() : void
      {
         var queryStringScene:String = ProxyUtils.getQueryStringData(this.shell.root.loaderInfo,"overrideScene") as String;
         if(queryStringScene)
         {
            shellApi.sceneManager.gameData.overrideScene = queryStringScene;
         }
         var islandManager:IslandManagerBrowser = this.shellApi.addManager(new IslandManagerBrowser(),IIslandManager) as IslandManagerBrowser;
         islandManager.gameData = shellApi.sceneManager.gameData;
         islandManager.hudGroupClass = HudPopBrowser;
         islandManager.doorGroupClass = DoorGroupPop;
         shellApi.addManager(new PhotoManager());
         this.shellApi.photoManager.restore(this.shellApi.profileManager.active.photos);
         shellApi.profileManager.updateCredits();
         (shellApi.siteProxy as DataStoreProxyPopBrowser).setupLogoutTimeout();
         super.addManagers();
         super.createDevTools();
         built();
      }
   }
}

