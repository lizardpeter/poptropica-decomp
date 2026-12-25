package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.external.ExternalInterface;
   import flash.utils.getTimer;
   import game.adparts.parts.AdVideo;
   import game.creators.ui.ToolTipCreator;
   import game.data.ParamData;
   import game.managers.ads.AdManager;
   import game.scene.template.ads.AdVideoGroup;
   import game.ui.popup.Popup;
   import game.utils.AdUtils;
   
   public class AutoCardVideo extends Popup
   {
      
      private var _videoGroup:AdVideoGroup;
      
      private var _videoEntity:Entity;
      
      private var _timer:uint;
      
      private var _subchoice:String;
      
      private var _sponsorURL:String;
      
      private var _adManager:AdManager;
      
      public function AutoCardVideo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         if(super.data.swfPath.substr(0,7) != "limited")
         {
            super.data.swfPath = "limited/" + super.data.swfPath;
         }
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      override public function loaded() : void
      {
         var urlParam:ParamData = null;
         var j:int = 0;
         var button:MovieClip = null;
         var videoData:Object = null;
         var autoVid:AdVideo = null;
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         if(super.screen == null)
         {
            trace("Can\'t find popup: " + super.data.swfPath);
            super.close();
            return;
         }
         super.centerPopupToDevice();
         _adManager = super.shellApi.adManager as AdManager;
         if(!super.campaignData)
         {
            trace("Error :: AutoCardVideo : campaignData has not been defined, is required to proceed.");
            super.close();
            return;
         }
         _adManager.track(super.campaignData.campaignId,"VideoPopupImpression","Video Popup","");
         _timer = getTimer();
         if(ExternalInterface.available)
         {
            ExternalInterface.call("hideWrapper");
         }
         if(super.screen["closeButton"] != null)
         {
            super.screen.closeButton = null;
         }
         setupButton(super.screen.btnClose,closePopup);
         for(j = 0; j < super.campaignData.clickUrls.length; )
         {
            urlParam = super.campaignData.clickUrls.getParamByIndex(j);
            if(super.screen[urlParam.id] != null)
            {
               button = super.screen[urlParam.id];
               setupButton(button,Command.create(visitSponsorSite,String(urlParam.value)));
            }
            j++;
         }
         _videoGroup = AdVideoGroup(super.shellApi.sceneManager.currentScene.groupManager.getGroupById("AdVideoGroup"));
         if(_videoGroup == null)
         {
            _videoGroup = new AdVideoGroup();
         }
         videoData = {};
         videoData.campaign_name = super.campaignData.campaignId;
         videoData.width = super.screen.videoContainer.width / super.screen.videoContainer.scaleX;
         videoData.height = super.screen.videoContainer.height / super.screen.videoContainer.scaleY;
         videoData.choice = "Video";
         videoData.subchoice = "";
         videoData.videoFile = super.campaignData.video;
         videoData.clickURL = super.campaignData.clickUrls.byIndex(0);
         _videoEntity = _videoGroup.setupAutoCardVideo(this,super.screen.videoContainer,super.screen,videoData);
         super.loaded();
         if(super.data.autoPlay)
         {
            autoVid = _videoEntity.get(AdVideo);
            autoVid.fnClick();
         }
      }
      
      private function closePopup(button:Entity) : void
      {
         var elapsedTime:uint = Math.round((getTimer() - _timer) / 1000);
         _adManager.track(super.campaignData.campaignId,"TotalTime","","","TimeSpent",elapsedTime);
         _videoGroup.removeVideo(_videoEntity);
         if(ExternalInterface.available)
         {
            ExternalInterface.call("unhideWrapper");
         }
         super.close();
      }
      
      private function setupButton(button:MovieClip, action:Function) : void
      {
         var buttonEntity:Entity = new Entity();
         buttonEntity.add(new Spatial(button.x,button.y));
         buttonEntity.add(new Display(button));
         super.addEntity(buttonEntity);
         ToolTipCreator.addToEntity(buttonEntity);
         var interaction:Interaction = InteractionCreator.addToEntity(buttonEntity,["click"],button);
         interaction.click.add(action);
      }
      
      private function visitSponsorSite(button:Entity, url:String) : void
      {
         _sponsorURL = url;
         _subchoice = button.get(Display).displayObject.getChildAt(0).name;
         if(_subchoice.substr(0,8) == "instance")
         {
            _subchoice = "";
         }
         if(_sponsorURL)
         {
            AdManager.visitSponsorSite(super.shellApi,super.campaignData.campaignId,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         _adManager.track(super.campaignData.campaignId,"ClickToSponsor","Video Popup",_subchoice);
         AdUtils.openSponsorURL(super.shellApi,_sponsorURL);
      }
   }
}

