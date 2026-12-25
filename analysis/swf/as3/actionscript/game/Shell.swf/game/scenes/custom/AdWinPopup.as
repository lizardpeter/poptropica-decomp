package game.scenes.custom
{
   import com.poptropica.AppConfig;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.ui.CardItem;
   import game.data.ads.CampaignData;
   import game.managers.ads.AdManager;
   import game.scene.template.ui.CardGroupPop;
   import game.ui.card.CardView;
   
   public class AdWinPopup extends AdBasePopup
   {
      
      private const BITMAP_CARD_SCALE:Number = 2;
      
      private var _cardGroup:CardGroupPop;
      
      private var _cardView1:CardView;
      
      private var _cardView2:CardView;
      
      public function AdWinPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _popupType = "Win";
         super.init(container);
         AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"Win",_trackingChoice);
         super.shellApi.completeEvent(_questName + "Completed");
      }
      
      override protected function setupPopup() : void
      {
         _cardGroup = CardGroupPop(super.getGroupById("cardGroup"));
         if(!_cardGroup)
         {
            _cardGroup = CardGroupPop(super.addChildGroup(new shellApi.itemManager.cardGroupClass()));
         }
         var campaignData:CampaignData = AdManager(super.shellApi.adManager).getActiveCampaign(super.campaignData.campaignId);
         if(campaignData == null)
         {
            trace("Can\'t find data for campaign " + super.campaignData.campaignId);
         }
         else
         {
            trace("AdWinPopup: Getting campaign data for " + super.campaignData.campaignId);
            if(super.shellApi.profileManager.active.gender == "female")
            {
               loadCards(campaignData.girlcards);
            }
            else
            {
               loadCards(campaignData.boycards);
            }
         }
      }
      
      private function loadCards(cardData:Vector.<String>) : void
      {
         var i:int = 0;
         var cardID:String = null;
         var gameID:String = null;
         var index:int = 0;
         var vClip:MovieClip = null;
         var ItemCardID:String = null;
         var spatial:Spatial = null;
         var containerClip:MovieClip = null;
         trace("AdWinPopup: cardData: " + cardData);
         if(cardData == null)
         {
            return;
         }
         var cardPos:int = 0;
         for(i = 0; i != cardData.length; i++)
         {
            cardID = cardData[i];
            gameID = super.campaignData.gameID;
            if(gameID != "")
            {
               index = cardID.indexOf(gameID);
               if(index == -1)
               {
                  trace("AdWinPopup: no card found with game ID " + gameID);
                  continue;
               }
               if(!AppConfig.mobile && cardID.indexOf("Mobile") == cardID.length - "Mobile".length)
               {
                  trace("AdWinPopup: skipping card " + cardID);
                  continue;
               }
               if(AppConfig.mobile && cardID.indexOf("Web") == cardID.length - "Web".length)
               {
                  trace("AdWinPopup: skipping card " + cardID);
                  continue;
               }
               cardID = cardID.substr(0,index);
            }
            if(++cardPos == 3)
            {
               return;
            }
            vClip = super.screen["card" + cardPos];
            if(vClip != null)
            {
               vClip.visible = false;
               super.shellApi.getItem(cardID,"custom",false);
               ItemCardID = "item" + cardID;
               containerClip = null;
               if(cardPos == 1)
               {
                  containerClip = super.screen["card1"];
                  _cardView1 = _cardGroup.createCardViewByItem(this,super.screen,ItemCardID,"custom",null,onCardLoaded1);
                  spatial = _cardView1.cardEntity.get(Spatial);
               }
               else if(cardPos == 2)
               {
                  containerClip = super.screen["card2"];
                  _cardView2 = _cardGroup.createCardViewByItem(this,super.screen,ItemCardID,"custom",null,onCardLoaded2);
                  spatial = _cardView2.cardEntity.get(Spatial);
               }
               if(containerClip)
               {
                  spatial.x = containerClip.x;
                  spatial.y = containerClip.y;
                  spatial.scaleX = spatial.scaleY = containerClip.scaleX;
                  spatial.rotation = containerClip.rotation;
               }
            }
         }
      }
      
      private function onCardLoaded1(cardItem:CardItem = null) : void
      {
         _cardView1.bitmapCardAll(2);
         _cardView1.hide(false);
      }
      
      private function onCardLoaded2(cardItem:CardItem = null) : void
      {
         _cardView2.bitmapCardAll(2);
         _cardView2.hide(false);
      }
   }
}

