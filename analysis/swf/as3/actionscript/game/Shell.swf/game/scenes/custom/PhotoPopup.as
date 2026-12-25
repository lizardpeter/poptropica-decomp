package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.ui.ToolTipCreator;
   import game.managers.ads.AdManager;
   import game.scene.template.PhotoGroup;
   import game.ui.popup.Popup;
   import game.utils.AdUtils;
   
   public class PhotoPopup extends Popup
   {
      
      private var _sponsorURL:String;
      
      private var tookPhoto:Boolean = false;
      
      private var photoID:String;
      
      public function PhotoPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "limited/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      override public function loaded() : void
      {
         photoID = super.data.param1;
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         setupButton(super.screen["quitButton"],closePopup);
         setupButton(super.screen["photoButton"],takePhoto);
         _sponsorURL = super.campaignData.clickUrls.getParamByIndex(0).value;
         setupButton(super.screen["clickURL"],visitSponsorSite);
         if(super.shellApi.photoManager.checkIsTaken(photoID,"custom"))
         {
            tookPhoto = true;
            super.screen["photoInfo"].gotoAndStop(2);
         }
         else
         {
            super.screen["photoInfo"].gotoAndStop(1);
         }
         super.loaded();
      }
      
      private function setupButton(button:MovieClip, action:Function) : void
      {
         var buttonEntity:Entity = null;
         var interaction:Interaction = null;
         if(button == null)
         {
            trace("null button");
         }
         else
         {
            button.alpha = 0;
            buttonEntity = new Entity();
            buttonEntity.add(new Spatial(button.x,button.y));
            buttonEntity.add(new Display(button));
            buttonEntity.get(Display).alpha = 0;
            if(button.parent != super.screen)
            {
               super.screen.addChild(button);
            }
            super.addEntity(buttonEntity);
            ToolTipCreator.addToEntity(buttonEntity);
            interaction = InteractionCreator.addToEntity(buttonEntity,["click"],button);
            interaction.click.add(action);
         }
      }
      
      private function closePopup(button:Entity) : void
      {
         super.shellApi.adManager.track(super.campaignData.campaignId,"Quit","Photobooth");
         super.close();
      }
      
      private function visitSponsorSite(button:Entity) : void
      {
         if(_sponsorURL)
         {
            AdManager.visitSponsorSite(super.shellApi,super.campaignData.campaignId,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         super.shellApi.adManager.track(super.campaignData.campaignId,"ClickToSponsor","Entered","Photobooth");
         AdUtils.openSponsorURL(super.shellApi,_sponsorURL);
      }
      
      private function takePhoto(button:Entity) : void
      {
         var photoGroup:PhotoGroup = null;
         if(tookPhoto)
         {
            closePopup(button);
         }
         else
         {
            super.shellApi.adManager.track(super.campaignData.campaignId,"TakePicture");
            photoGroup = PhotoGroup(super.shellApi.sceneManager.currentScene.getGroupById("photoGroup"));
            photoGroup.takePhoto(photoID,"custom");
            super.screen["photoInfo"].gotoAndStop(2);
            tookPhoto = true;
         }
      }
   }
}

