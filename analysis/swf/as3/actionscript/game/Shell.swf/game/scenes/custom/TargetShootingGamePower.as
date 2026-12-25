package game.scenes.custom
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.ui.CardItem;
   import game.creators.ui.ToolTipCreator;
   import game.managers.ads.AdManager;
   import game.scene.template.ui.CardGroupPop;
   import game.scenes.custom.targetShootingSystems.TargetShootingSystem;
   import game.ui.card.CardView;
   import game.ui.popup.Popup;
   import game.utils.AdUtils;
   
   public class TargetShootingGamePower extends Popup
   {
      
      private var _campaignName:String;
      
      private var _clickURL:String;
      
      private var _clickURLButton:Entity;
      
      private var _playButton:Entity;
      
      private var _quitButton:Entity;
      
      private var _curScreen:MovieClip;
      
      private var _cardView:CardView;
      
      private var _cardGroup:CardGroupPop;
      
      private var _system:System;
      
      private var _choice:String = "";
      
      private var _subchoice:String = "";
      
      private var _timeout:Number = 0;
      
      private var _scoreThreshold:int = 500;
      
      private var _cardID:String = "2600";
      
      private var _gamePath:String;
      
      private var _gameXML:XML;
      
      private const BITMAP_CARD_SCALE:Number = 2;
      
      public function TargetShootingGamePower()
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
         var path:String = "limited/" + super.data.swfPath.replace("swf","xml");
         var lastPos:int = path.lastIndexOf("/");
         _gamePath = path.substr(0,lastPos + 1);
         super.shellApi.loadFile(super.shellApi.dataPrefix + path,gameXMLLoaded);
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      private function gameXMLLoaded(gameXML:XML) : void
      {
         if(gameXML != null)
         {
            _gameXML = gameXML;
            if(gameXML.campaign)
            {
               _campaignName = gameXML.campaign;
            }
            if(gameXML.clickURL)
            {
               _clickURL = gameXML.clickURL;
            }
         }
      }
      
      override public function loaded() : void
      {
         super.screen = MovieClip(super.getAsset(super.data.swfPath,true));
         centerPopupToDevice();
         if(super.screen.content.gameWinNoCard)
         {
            super.screen.content.gameWinNoCard.visible = false;
         }
         if(super.screen.content.gameWinEarnedCard)
         {
            super.screen.content.gameWinEarnedCard.visible = false;
         }
         if(super.screen.content.gameWinHasCard)
         {
            super.screen.content.gameWinHasCard.visible = false;
         }
         if(super.screen.content.gameScreen)
         {
            super.screen.content.gameScreen.visible = false;
         }
         if(super.screen.content.gameStartScreen)
         {
            _curScreen = super.screen.content.gameStartScreen;
            _playButton = setupButton(_curScreen["playButton"],onPlayClicked);
            _quitButton = setupButton(_curScreen["quitButton"],onQuitClicked);
            _clickURLButton = setupButton(_curScreen["clickURL"],visitSponsorSite);
            _choice = "Start";
            _subchoice = "PopupGame";
         }
         super.loaded();
      }
      
      private function setupButton(button:MovieClip, action:Function) : Entity
      {
         var buttonEntity:Entity = null;
         var interaction:Interaction = null;
         if(button == null)
         {
            trace("null button");
            return null;
         }
         button.alpha = 0;
         buttonEntity = new Entity();
         buttonEntity.add(new Spatial(button.x,button.y));
         buttonEntity.add(new Display(button));
         buttonEntity.get(Display).alpha = 0;
         super.addEntity(buttonEntity);
         ToolTipCreator.addToEntity(buttonEntity);
         interaction = InteractionCreator.addToEntity(buttonEntity,["click"],button);
         interaction.click.add(action);
         return buttonEntity;
      }
      
      private function onPlayClicked(entity:Entity) : void
      {
         super.shellApi.adManager.track(_campaignName,_choice,_subchoice);
         _curScreen.visible = false;
         this.removeEntity(_playButton);
         this.removeEntity(_quitButton);
         this.removeEntity(_clickURLButton);
         loadGame();
      }
      
      private function onReplayClicked(entity:Entity) : void
      {
         super.shellApi.adManager.track(_campaignName,"Replay",_subchoice);
         _curScreen.visible = false;
         loadGame(true);
      }
      
      private function onQuitClicked(entity:Entity) : void
      {
         super.remove();
      }
      
      private function loadGame(replay:Boolean = false) : void
      {
         _curScreen = super.screen.content.gameScreen;
         _curScreen.visible = true;
         _system = this.addSystem(new TargetShootingSystem(this,_curScreen,_gamePath,super.screen.content.scoreClip,_gameXML),2);
      }
      
      public function endGame(score:Number) : void
      {
         this.removeSystem(_system);
         _curScreen.visible = false;
         _choice = "Win";
         if(score < _scoreThreshold)
         {
            _subchoice = "No Card";
            _curScreen = super.screen.content.gameWinNoCard;
         }
         else if(!super.shellApi.checkHasItem(_cardID,"custom"))
         {
            super.shellApi.getItem(_cardID,"custom");
            _subchoice = "Earned Card";
            _curScreen = super.screen.content.gameWinEarnedCard;
            loadCard();
         }
         else
         {
            _subchoice = "Has Card";
            _curScreen = super.screen.content.gameWinHasCard;
         }
         if(_curScreen)
         {
            _curScreen.visible = true;
            _playButton = setupButton(_curScreen["replayButton"],onReplayClicked);
            _quitButton = setupButton(_curScreen["quitButton"],onQuitClicked);
            _clickURLButton = setupButton(_curScreen["clickURL"],visitSponsorSite);
         }
         super.shellApi.adManager.track(_campaignName,_choice,_subchoice);
      }
      
      private function visitSponsorSite(button:Entity) : void
      {
         if(_clickURL)
         {
            AdManager.visitSponsorSite(super.shellApi,_campaignName,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         super.shellApi.adManager.track(_campaignName,"ClickToSponsor",_choice,_subchoice);
         AdUtils.openSponsorURL(super.shellApi,_clickURL);
      }
      
      private function loadCard() : void
      {
         var cardID:String = null;
         var spatial:Spatial = null;
         _cardGroup = super.getGroupById("cardGroup") as CardGroupPop;
         if(!_cardGroup)
         {
            _cardGroup = super.addChildGroup(new shellApi.itemManager.cardGroupClass()) as CardGroupPop;
         }
         var vClip:MovieClip = _curScreen.cardClip;
         if(vClip != null)
         {
            vClip.visible = false;
            cardID = "item" + _cardID;
            _cardView = _cardGroup.createCardViewByItem(this,_curScreen,cardID,"custom",null,onCardLoaded);
            spatial = _cardView.cardEntity.get(Spatial);
            spatial.x = vClip.x;
            spatial.y = vClip.y;
            spatial.scaleX = spatial.scaleY = vClip.scaleX;
            spatial.rotation = vClip.rotation;
         }
      }
      
      private function onCardLoaded(cardItem:CardItem = null) : void
      {
         _cardView.bitmapCardAll(2);
         _cardView.hide(false);
      }
   }
}

