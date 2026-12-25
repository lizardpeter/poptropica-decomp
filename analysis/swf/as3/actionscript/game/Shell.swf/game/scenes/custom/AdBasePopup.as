package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import game.creators.ui.ToolTipCreator;
   import game.managers.ads.AdManager;
   import game.ui.popup.Popup;
   import game.util.ClassUtils;
   import game.utils.AdUtils;
   
   public class AdBasePopup extends Popup
   {
      
      protected var _gameType:String;
      
      protected var _questName:String;
      
      protected var _returnX:Number = 0;
      
      protected var _returnY:Number = 0;
      
      protected var _swfName:String;
      
      protected var _swfPath:String;
      
      protected var _popupType:String;
      
      protected var _trackingChoice:String;
      
      public function AdBasePopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.id = "AdPopup";
         _popupType += super.campaignData.gameID;
         _trackingChoice = _gameType + super.campaignData.gameID;
         _questName = AdUtils.convertNameToQuest(super.campaignData.campaignId);
         _swfName = "/" + _popupType + ".swf";
         super.darkenBackground = true;
         super.groupPrefix = "limited/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         _swfPath = _questName + _swfName;
         super.loadFiles([_swfPath]);
      }
      
      public function setReturnPos(returnX:Number, returnY:Number) : void
      {
         _returnX = returnX;
         _returnY = returnY;
      }
      
      override public function loaded() : void
      {
         var shape:Shape = null;
         if(super.screen == null)
         {
            super.screen = MovieClip(super.getAsset(_swfPath,true));
         }
         if(super.screen == null)
         {
            trace("AdBasePopup: Can\'t find popup: " + _swfPath);
         }
         else
         {
            trace("AdBasePopup: loaded popup: " + _swfPath);
            super.centerPopupToDevice();
            shape = new Shape();
            shape.graphics.beginFill(0);
            shape.graphics.drawRect(-960,-640,3 * 960,3 * 640);
            shape.graphics.drawRect(0,0,960,640);
            shape.graphics.endFill();
            shape = Shape(super.screen.addChild(shape));
            shape.x = -480;
            shape.y = -320;
            if(super.screen["closeButton"] != null)
            {
               super.screen.closeButton = null;
            }
            setupButton(super.screen["clickURL"],visitSponsorSite);
            setupButton(super.screen["quitButton"],closePopup);
            if(super.screen["replayButton"] != null)
            {
               setupButton(super.screen["replayButton"],replayGame);
            }
            setupPopup();
         }
         super.loaded();
         var scene:Group = super.shellApi.sceneManager.currentScene;
         this.id = "CurrentAdPopup";
         var popup:Popup = Popup(scene.getGroupById("AdPopup"));
         if(popup)
         {
            trace("AdBaseGroup: remove " + popup);
            popup.remove();
            super.parent.pause(false);
         }
         this.id = "AdPopup";
      }
      
      protected function setupPopup() : void
      {
      }
      
      protected function setupButton(button:MovieClip, action:Function, hide:Boolean = true, interactionType:String = "click") : Entity
      {
         var buttonEntity:Entity = null;
         var interaction:Interaction = null;
         if(button == null)
         {
            trace("null button");
         }
         else
         {
            if(hide)
            {
               button.alpha = 0;
            }
            buttonEntity = new Entity();
            buttonEntity.add(new Spatial(button.x,button.y));
            buttonEntity.add(new Display(button));
            if(hide)
            {
               buttonEntity.get(Display).alpha = 0;
            }
            if(button.parent != super.screen)
            {
               super.screen.addChild(button);
            }
            super.addEntity(buttonEntity);
            ToolTipCreator.addToEntity(buttonEntity);
            interaction = InteractionCreator.addToEntity(buttonEntity,[interactionType],button);
            if(interactionType == "click")
            {
               interaction.click.add(action);
            }
            else if(interactionType == "down")
            {
               interaction.down.add(action);
            }
         }
         return buttonEntity;
      }
      
      protected function replayGame(button:Entity) : void
      {
         playGame(true);
      }
      
      protected function playGame(replay:Boolean = false) : void
      {
         var sceneClass:Class = null;
         var popupClass:Class = null;
         var popup:Popup = null;
         if(replay)
         {
            AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"Replay",_trackingChoice,"Clicked Replay Button");
         }
         else if(super.shellApi.checkEvent(_questName + _trackingChoice + "Completed"))
         {
            AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"Replay",_trackingChoice,"Replay Start Popup");
         }
         else
         {
            AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"Start",_trackingChoice);
         }
         if(_gameType == "Quest")
         {
            sceneClass = ClassUtils.getClassByName("game.scenes.custom.questGame.QuestGame");
            super.shellApi.loadScene(sceneClass);
            super.close();
         }
         else
         {
            popupClass = ClassUtils.getClassByName(super.campaignData.gameClass);
            if(!popupClass)
            {
               trace("Error :: AdStartGamePopup : " + super.campaignData.gameClass + " is not a valid class name.");
               return;
            }
            popup = super.shellApi.sceneManager.currentScene.addChildGroup(new popupClass()) as Popup;
            popup.campaignData = super.campaignData;
            popup.init(super.shellApi.sceneManager.currentScene.overlayContainer);
         }
      }
      
      private function visitSponsorSite(button:Entity) : void
      {
         if(super.campaignData.clickURL)
         {
            AdManager.visitSponsorSite(super.shellApi,super.campaignData.campaignId,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"ClickToSponsor",_popupType,_trackingChoice);
         AdUtils.openSponsorURL(super.shellApi,super.campaignData.clickURL);
      }
      
      protected function returnToInterior() : void
      {
         var sceneClass:Class = ClassUtils.getClassByName("game.scenes.custom.questInterior.QuestInterior");
         AdManager(super.shellApi.adManager).returnToInterior = true;
         var className:String = ClassUtils.getNameByObject(this);
         AdManager(super.shellApi.adManager).wonQuest = className.indexOf("Win") != -1;
         if(_returnY == 0)
         {
            super.shellApi.loadScene(sceneClass);
         }
         else
         {
            super.shellApi.loadScene(sceneClass,_returnX,_returnY);
         }
         super.close();
      }
      
      protected function closePopup(button:Entity) : void
      {
         super.close();
      }
   }
}

