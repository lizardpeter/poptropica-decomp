package game.scene.template.ui
{
   import engine.util.Command;
   import game.components.ui.CardItem;
   import game.data.ui.card.CardAction;
   import game.data.ui.card.CardItemData;
   import game.managers.ads.AdManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.utils.AdUtils;
   
   public class CardGroupPop extends CardGroup
   {
      
      public function CardGroupPop()
      {
         super();
      }
      
      override public function onCardDataXmlLoaded(cardXml:XML, cardItem:CardItem, loadDisplay:Boolean, handler:Function = null) : void
      {
         var message:String = null;
         try
         {
            if(cardXml == null)
            {
               message = "CardGroup :: Card XML not found.";
               throw new Error(message);
            }
            if(cardItem.cardData == null)
            {
               cardItem.cardData = new CardItemData();
            }
            cardItem.cardData.parse(cardXml);
            if(DataUtils.validString(cardItem.cardData.campaignId))
            {
               AdManager(super.shellApi.adManager).cardApplyCampaign(cardItem.cardData,Command.create(super.onCardDataLoaded,cardItem,loadDisplay,handler));
            }
            else
            {
               super.onCardDataLoaded(cardItem,loadDisplay,handler);
            }
         }
         catch(e:Error)
         {
            trace("Error :: CardGroup : " + e);
            if(handler != null)
            {
               handler(cardItem);
            }
         }
      }
      
      override protected function handleAction(cardItem:CardItem, cardAction:CardAction) : void
      {
         var url:String = null;
         super.handleAction(cardItem,cardAction);
         switch(cardAction.type)
         {
            case "gotoUrl":
               url = String(cardAction.params.byId("urlId"));
               if(!DataUtils.validString(url))
               {
                  url = String(cardAction.params.byIndex(0));
               }
               if(url)
               {
                  AdManager.visitSponsorSite(super.shellApi,cardItem.cardData.campaignId,triggerSponsorSite,cardItem,cardAction);
               }
               break;
            case "loadAS2Scene":
               if(PlatformUtils.inBrowser)
               {
                  openAS2Scene(cardItem,cardAction);
               }
         }
      }
      
      private function triggerSponsorSite(cardItem:CardItem, cardAction:CardAction) : void
      {
         var url:String = String(cardAction.params.byId("urlId"));
         if(!DataUtils.validString(url))
         {
            url = String(cardAction.params.byIndex(0));
         }
         track(cardItem,cardAction);
         AdUtils.openSponsorURL(super.shellApi,url);
         _blockParentClose = true;
      }
      
      private function openAS2Scene(cardItem:CardItem, cardAction:CardAction) : void
      {
         var section:String = String(cardAction.params.byId("section"));
         var island:String = String(cardAction.params.byId("island"));
         var scene:String = String(cardAction.params.byId("scene"));
         var coords:String = String(cardAction.params.byId("coords"));
         trace("CardGroupPop :: openAS2Scene :: going to AS2: " + island + "/" + scene + "/" + coords);
         (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section(section,island,scene,coords);
      }
      
      override protected function track(cardItem:CardItem, cardAction:CardAction, event:String = null) : void
      {
         var impressions:String = null;
         var eventType:String = cardAction.params.byId("eventtype");
         if(event != null)
         {
            eventType = event;
         }
         var choice:String = DataUtils.useString(cardAction.params.byId("choice"),"");
         var subchoice:String = DataUtils.useString(cardAction.params.byId("subchoice"),"");
         if(cardItem.cardData.campaignData && cardItem.cardData.campaignData.impressionUrls)
         {
            impressions = cardItem.cardData.campaignData.impressionUrls.byIndex(0);
            if(impressions != null)
            {
               AdUtils.sendTrackingPixels(super.shellApi,impressions);
            }
         }
         if(cardItem.cardData.campaignId && cardItem.cardData.type == "custom")
         {
            if(cardItem.currentRadioBtnValue != null && eventType != "gotoUrl" && eventType != null)
            {
               subchoice = cardItem.currentRadioBtnValue;
            }
            super.shellApi.adManager.track(cardItem.cardData.campaignId,eventType,choice,subchoice);
         }
         else
         {
            trace("CardGroup :: track : event: " + eventType + ", choice: " + choice + ", subchoice: " + subchoice);
            super.shellApi.track(eventType,choice,subchoice);
         }
      }
   }
}

