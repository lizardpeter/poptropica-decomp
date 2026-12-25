package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.ui.ToolTipCreator;
   import game.data.ParamData;
   import game.managers.ads.AdManager;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   import game.utils.AdUtils;
   
   public class InfoPopup extends Popup
   {
      
      private var _sponsorURL:String;
      
      public function InfoPopup()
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
         var targetProportions:Number = NaN;
         var destProportions:Number = NaN;
         var scale:Number = NaN;
         var urlParam:ParamData = null;
         var j:int = 0;
         var button:MovieClip = null;
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         if(super.screen == null)
         {
            trace("Can\'t find popup: " + super.data.swfPath);
         }
         else
         {
            targetProportions = super.shellApi.viewportWidth / super.shellApi.viewportHeight;
            destProportions = 1.5;
            if(destProportions >= targetProportions)
            {
               scale = super.shellApi.viewportWidth / 960;
            }
            else
            {
               scale = super.shellApi.viewportHeight / 640;
            }
            super.screen.x = super.shellApi.viewportWidth / 2 - 960 * scale / 2;
            super.screen.y = super.shellApi.viewportHeight / 2 - 640 * scale / 2;
            super.screen.scaleX = super.screen.scaleY = scale;
            if(super.screen["closeButton"] != null)
            {
               super.screen.closeButton = null;
            }
            setupButton(super.screen.btnClose,closePopup,null);
            for(j = 0; j < super.campaignData.clickUrls.length; )
            {
               urlParam = super.campaignData.clickUrls.getParamByIndex(j);
               if(super.screen[urlParam.id] != null)
               {
                  button = super.screen[urlParam.id];
                  setupButton(button,Command.create(visitSponsorSite,String(urlParam.value)),null);
               }
               j++;
            }
         }
         SceneUtil.lockInput(super.parent,false);
         super.loaded();
      }
      
      private function closePopup(button:Entity) : void
      {
         super.close();
      }
      
      private function setupButton(button:MovieClip, action:Function, id:String) : void
      {
         var buttonEntity:Entity = new Entity();
         buttonEntity.add(new Spatial(button.x,button.y));
         buttonEntity.add(new Display(button));
         if(id)
         {
            buttonEntity.add(new Id(id));
         }
         super.addEntity(buttonEntity);
         ToolTipCreator.addToEntity(buttonEntity);
         var interaction:Interaction = InteractionCreator.addToEntity(buttonEntity,["click"],button);
         interaction.click.add(action);
      }
      
      private function visitSponsorSite(button:Entity, url:String) : void
      {
         _sponsorURL = url;
         if(_sponsorURL)
         {
            AdManager.visitSponsorSite(super.shellApi,super.campaignData.campaignId,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         super.shellApi.adManager.track(super.campaignData.campaignId,"ClickToSponsor","InfoPopup");
         AdUtils.openSponsorURL(super.shellApi,_sponsorURL);
      }
   }
}

