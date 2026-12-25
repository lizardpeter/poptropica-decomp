package com.poptropica.shells.browser.steps
{
   import com.poptropica.shellSteps.shared.GetFirstScene;
   import game.data.comm.PopResponse;
   import game.data.game.GameData;
   import game.managers.ProfileManager;
   import game.managers.SceneManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.PopDataStoreRequest;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   
   public class BrowserStepGetFirstScene extends GetFirstScene
   {
      
      public function BrowserStepGetFirstScene()
      {
         super();
         stepDescription = "Initializing first scene";
      }
      
      override protected function build() : void
      {
         var siteProxy:DataStoreProxyPopBrowser = null;
         var req:DataStoreRequest = null;
         var profileManager:ProfileManager = shellApi.getManager(ProfileManager) as ProfileManager;
         var sceneManager:SceneManager = shellApi.getManager(SceneManager) as SceneManager;
         var gameData:GameData = sceneManager.gameData;
         var readyToAdvance:Boolean = true;
         if(gameData.overrideScene)
         {
            trace("Shell :: BrowserStepGetFirstScene : gamedata overrides scene",profileManager.active.scene,"with",sceneManager.gameData.overrideScene);
            profileManager.active.scene = gameData.overrideScene;
            profileManager.save();
         }
         else if(PlatformUtils.inBrowser)
         {
            siteProxy = shellApi.siteProxy as DataStoreProxyPopBrowser;
            if(siteProxy.inboundToken.nextScene)
            {
               profileManager.active.scene = siteProxy.inboundToken.nextScene;
               profileManager.active.lastX = siteProxy.inboundToken.nextX;
               profileManager.active.lastY = siteProxy.inboundToken.nextY;
               profileManager.active.lastDirection = siteProxy.inboundToken.nextDirection;
               sceneManager.previousScene = siteProxy.inboundToken.prevScene;
               sceneManager.previousSceneX = siteProxy.inboundToken.prevX;
               sceneManager.previousSceneY = siteProxy.inboundToken.prevY;
               sceneManager.previousSceneDirection = siteProxy.inboundToken.prevDirection;
               super.checkActiveSceneValid();
               profileManager.save();
            }
            else if(profileManager.active.scene == null)
            {
               trace("Shell :: BrowserStepGetFirstScene : requesting last scene data from server, waiting on response.");
               req = PopDataStoreRequest.lastSceneRetrievalRequest();
               req.requestTimeoutMillis = 1000;
               siteProxy.call(req,onLastAS3Scene);
               readyToAdvance = false;
            }
            else if(!super.checkActiveSceneValid())
            {
               profileManager.save();
            }
         }
         else if(!super.checkActiveSceneValid())
         {
            profileManager.save();
         }
         if(readyToAdvance)
         {
            built();
         }
      }
      
      private function onLastAS3Scene(result:PopResponse) : void
      {
         var profileManager:ProfileManager = null;
         if(result.succeeded && result.data != null && !DataUtils.isNull(result.data.scene_name) && !DataUtils.isNull(result.data.island_name))
         {
            trace("Shell :: BrowserStepGetFirstScene : last scene data from server successfully received.");
            profileManager = shellApi.profileManager;
            profileManager.active.scene = ProxyUtils.getSceneClassName(result.data.scene_name,ProxyUtils.convertIslandFromServerFormat(result.data.island_name));
            profileManager.active.lastX = result.data.x;
            profileManager.active.lastY = result.data.y;
            profileManager.active.lastDirection = result.data.direction == "L" ? "left" : "right";
            checkActiveSceneValid();
            profileManager.save();
         }
         else
         {
            checkActiveSceneValid();
            trace(" ERROR :: Shell :: BrowserStepGetFirstScene : failed to receive valid last scene data from server.");
         }
         built();
      }
   }
}

