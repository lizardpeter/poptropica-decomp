package game.systems.scene.browser
{
   import game.data.scene.DoorData;
   import game.proxy.browser.AdProxyUtils;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.systems.scene.DoorSystemPop;
   import game.util.ClassUtils;
   
   public class DoorSystemBrowser extends DoorSystemPop
   {
      
      public function DoorSystemBrowser()
      {
         super();
      }
      
      override protected function loadNextScene(data:DoorData) : void
      {
         var destinationSpec:Object = null;
         var destinationScene:String = data.destinationScene;
         var destinationSceneX:Number = data.destinationSceneX;
         var destinationSceneY:Number = data.destinationSceneY;
         var destinationSceneDirection:String = data.destinationSceneDirection;
         if(destinationScene.indexOf("previousScene") > -1 || AdProxyUtils.checkReturnScene(_shellApi,destinationScene))
         {
            destinationScene = _shellApi.sceneManager.previousScene;
            destinationSceneX = _shellApi.sceneManager.previousSceneX;
            destinationSceneY = _shellApi.sceneManager.previousSceneY;
            destinationSceneDirection = _shellApi.sceneManager.previousSceneDirection;
         }
         if(destinationScene.indexOf(".") != -1)
         {
            _shellApi.loadScene(ClassUtils.getClassByName(destinationScene),destinationSceneX,destinationSceneY,destinationSceneDirection);
         }
         else if(data.doorLeadsToCommonRoom && _shellApi.profileManager.active.isGuest)
         {
            destinationSpec = {
               "section":"gameplay",
               "island":_shellApi.island,
               "scene":destinationScene,
               "x":destinationSceneX,
               "y":destinationSceneY
            };
            (_shellApi.siteProxy as DataStoreProxyPopBrowser).partiallyRegisterPlayerThenLoadAS2(destinationSpec);
         }
         else if("travelmap" == destinationScene)
         {
            (_shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("popup","travelmap");
         }
         else
         {
            (_shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("gameplay",_shellApi.island,destinationScene,destinationSceneX + "," + destinationSceneY);
         }
      }
   }
}

