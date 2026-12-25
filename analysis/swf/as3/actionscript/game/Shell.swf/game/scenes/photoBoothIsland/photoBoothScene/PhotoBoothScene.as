package game.scenes.photoBoothIsland.photoBoothScene
{
   import engine.group.Group;
   import engine.util.Command;
   import flash.events.KeyboardEvent;
   import flash.external.ExternalInterface;
   import flash.text.TextField;
   import game.data.ads.AdData;
   import game.managers.SceneManager;
   import game.managers.ads.AdManager;
   import game.managers.ads.AdManagerBrowser;
   import game.photoBooth.PhotoBooth;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.GameScene;
   import game.util.ClassUtils;
   import game.util.ProxyUtils;
   import game.utils.AdUtils;
   
   public class PhotoBoothScene extends GameScene
   {
      
      private const PHOTO_BOOTH_SUFFIX:String = "Interior/photobooth.xml";
      
      public function PhotoBoothScene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         var path:String = null;
         var tf:TextField = null;
         var campaignName:String = "PhotoBoothMysteryMap";
         var adData:AdData = shellApi.adManager.getAdData("Photo Booth Interior",true,false,"PhotoBoothIsland");
         var wrapperCampaign:String = adData.campaign_name.substr(10) + "PBWrapper";
         if(adData)
         {
            campaignName = adData.campaign_name;
            trace("PhotoBoothScene: found campaign: " + campaignName);
            path = shellApi.dataPrefix + "limited" + "/" + campaignName + "Interior/photobooth.xml";
            addChildGroup(new PhotoBooth(overlayContainer,path,campaignName)).removed.add(returnToPreviousScene);
         }
         else
         {
            tf = new TextField();
            tf.text = "Campaign Name:";
            tf.background = true;
            tf.backgroundColor = 16711680;
            tf.autoSize = "left";
            tf.x = shellApi.viewportWidth / 2 - tf.width;
            tf.y = shellApi.viewportHeight / 2 - tf.height / 2;
            overlayContainer.addChild(tf);
            tf = new TextField();
            tf.text = campaignName;
            tf.autoSize = "left";
            tf.background = true;
            tf.type = "input";
            tf.x = shellApi.viewportWidth / 2;
            tf.y = shellApi.viewportHeight / 2 - tf.height / 2;
            overlayContainer.addChild(tf);
            tf.addEventListener("keyUp",Command.create(enterText,tf));
            tf.stage.focus = tf;
         }
         super.loaded();
         var wrapperData:AdData = AdManagerBrowser(shellApi.adManager).getAdDataByCampaign(wrapperCampaign);
         trace("PHOTOBOOTH:" + wrapperData);
         if(wrapperData)
         {
            AdManager(shellApi.adManager).track(wrapperData.campaign_name,"AdImpression","Wrapper","offMain");
            AdUtils.sendTrackingPixels(shellApi,wrapperData.impressionURL);
            if(ExternalInterface.available)
            {
               if(wrapperData.campaign_name && wrapperData.campaign_name != "")
               {
                  ExternalInterface.call("showWrapper",wrapperData.campaign_name,wrapperData.clickURL,wrapperData.leftWrapper,wrapperData.rightWrapper);
               }
            }
         }
         else
         {
            AdManagerBrowser(shellApi.adManager).wrapperManager.clearWrapper();
         }
      }
      
      protected function enterText(event:KeyboardEvent, tf:TextField) : void
      {
         var url:String = null;
         if(event.charCode == 13)
         {
            url = shellApi.dataPrefix + "limited" + "/" + tf.text + "Interior/photobooth.xml";
            trace(url);
            addChildGroup(new PhotoBooth(overlayContainer,url));
         }
      }
      
      private function returnToPreviousScene(group:Group) : void
      {
         var sceneManager:SceneManager = shellApi.sceneManager;
         var destScene:String = sceneManager.previousScene;
         var destX:Number = sceneManager.previousSceneX;
         var destY:Number = sceneManager.previousSceneY;
         if(destScene.indexOf(".") > -1)
         {
            shellApi.loadScene(ClassUtils.getClassByName(destScene),destX,destY,sceneManager.previousSceneDirection);
         }
         else
         {
            (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("gameplay",ProxyUtils.getAS2LSO("TransitToken").data.prevIsland,destScene,destX,destY);
         }
      }
   }
}

