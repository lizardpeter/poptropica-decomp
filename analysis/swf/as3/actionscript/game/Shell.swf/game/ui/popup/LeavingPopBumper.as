package game.ui.popup
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.ui.CardItem;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.ui.card.CardAction;
   import game.data.ui.card.CardItemData;
   import game.managers.ads.AdManager;
   import game.util.DisplayPositionUtils;
   import game.util.SceneUtil;
   
   public class LeavingPopBumper extends Popup
   {
      
      private const _dialogText:String = "You are now leaving Poptropica.";
      
      private var _handler:Function;
      
      private var _campaignName:String;
      
      private var _cardItem:CardItem;
      
      private var _cardAction:CardAction;
      
      private var _cardData:CardItemData;
      
      public function LeavingPopBumper(handler:Function, campaignName:String, cardItem:CardItem = null, cardAction:CardAction = null)
      {
         _handler = handler;
         _campaignName = campaignName;
         _cardItem = cardItem;
         _cardAction = cardAction;
         if(cardItem)
         {
            _cardData = cardItem.cardData;
         }
         super();
         super.id = "LeavingPopBumper";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "ui/elements/";
         super.screenAsset = "dialogBox.swf";
         super.init(container);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         (super.screen["tf"] as TextField).htmlText = "You are now leaving Poptropica.";
         DisplayPositionUtils.centerWithinArea(super.screen,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",24,16777215);
         super.screen.okButton.visible = false;
         var cancelmBtn:Entity = ButtonCreator.createButtonEntity(super.screen.cancelButton,this,this.onCancelClick);
         ButtonCreator.addLabel(super.screen.cancelButton,"Cancel",labelFormat);
         super.screen.cancelButton.x = (super.screen.width - super.screen.cancelButton.width) / 2;
         var delay:Number = 0;
         var adManager:AdManager = super.shellApi.adManager as AdManager;
         if(adManager)
         {
            delay = adManager.bumperDelay;
            SceneUtil.addTimedEvent(this,new TimedEvent(delay,1,onTimeout),"leavingPop");
            this.groupReady();
         }
         else
         {
            close();
         }
      }
      
      private function onCancelClick(btnEntity:Entity = null) : void
      {
         if(_campaignName)
         {
            AdManager(super.shellApi.adManager).track(_campaignName,"CancelBumperClick");
         }
         super.playCancel();
         super.close();
      }
      
      private function onTimeout() : void
      {
         if(Boolean(_handler))
         {
            if(_cardItem)
            {
               _cardItem.cardData = _cardData;
               _handler(_cardItem,_cardAction);
            }
            else
            {
               _handler();
            }
         }
         super.close();
      }
   }
}

