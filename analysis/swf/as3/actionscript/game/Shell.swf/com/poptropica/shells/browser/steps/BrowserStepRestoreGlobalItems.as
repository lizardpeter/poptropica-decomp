package com.poptropica.shells.browser.steps
{
   import com.poptropica.AppConfig;
   import com.poptropica.shellSteps.shared.RestoreGlobalItems;
   import flash.net.SharedObject;
   import flash.net.URLVariables;
   import game.data.comm.PopResponse;
   import game.data.item.SuppressedStoreCards;
   import game.managers.ItemManagerPop;
   import game.managers.ProfileManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.GatewayConstants;
   import game.proxy.IDataStore2;
   import game.proxy.PopDataStoreRequest;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.util.ProxyUtils;
   
   public class BrowserStepRestoreGlobalItems extends RestoreGlobalItems
   {
      
      public static const ITEM_STATUS_GONE:int = 0;
      
      public static const ITEM_STATUS_NORMAL:int = 1;
      
      public static const ITEM_STATUS_RENTED:int = 2;
      
      public function BrowserStepRestoreGlobalItems()
      {
         super();
         stepDescription = "Restoring global items";
      }
      
      override protected function build() : void
      {
         restoreGlobalItems(onGlobalItemsRetrieved);
      }
      
      private function restoreGlobalItems(callback:Function = null) : void
      {
         if(shellApi.profileManager.active.isGuest)
         {
            super.restoreGlobalItemsFromProfile();
            if(Boolean(callback))
            {
               callback(new PopResponse(14,null,"No server data available for guest accounts. Use your existing values."));
            }
         }
         else
         {
            restoreGlobalItemsFromServer(callback);
         }
      }
      
      private function restoreGlobalItemsFromServer(callback:Function = null) : void
      {
         var req:DataStoreRequest = null;
         var canConnect:Boolean = shellApi.networkAvailable();
         var mayConnect:Boolean = AppConfig.retrieveFromExternal;
         if(canConnect && mayConnect)
         {
            trace("BrowserShell :: BrowserStepRestoreGlobalItems :: network IS available, retrieve global items form server.");
            req = PopDataStoreRequest.islandInfoRetrievalRequest(["Early","Store","Rental"],true);
            req.requestTimeoutMillis = 1000;
            (shellApi.siteProxy as IDataStore2).call(req,callback);
         }
         else
         {
            trace("BrowserShell :: BrowserStepRestoreGlobalItems :: network NOT available, cannot retrieve global items form server.");
            if(Boolean(callback))
            {
               callback(new PopResponse(22,null,"Network is " + (canConnect ? "" : "not") + " available. We may " + (mayConnect ? "" : "not") + " request."));
            }
         }
      }
      
      private function onGlobalItemsRetrieved(response:PopResponse) : void
      {
         if(response.succeeded)
         {
            if(response.data)
            {
               updateItemManager(restoreCards(response.data));
            }
         }
         else
         {
            trace(GatewayConstants.resultNameForCode(response.status),":",response.error);
         }
         built();
      }
      
      private function restoreCards(data:URLVariables) : Array
      {
         var itemData:Object;
         var itemNumber:String;
         var charLSO:SharedObject;
         var restoreConvertedCards:* = function(islandName:String, desiredStatus:int):void
         {
            if(data.items.hasOwnProperty(islandName))
            {
               trace("BrowserStepRestoreGlobalItems :: Island =",islandName);
               itemData = data.items[islandName];
               for(itemNumber in itemData)
               {
                  trace("BrowserStepRestoreGlobalItems :: Item =",itemNumber,"Status =",itemData[itemNumber]);
                  if(int(itemData[itemNumber]) == desiredStatus)
                  {
                     if(suppressedStoreCards.isItemConverted(Number(itemNumber),"store"))
                     {
                        storeItems.push(itemNumber);
                     }
                  }
               }
            }
         };
         var profileManager:ProfileManager = shellApi.profileManager;
         var storeItems:Array = [];
         var campaignItems:Array = [];
         var suppressedStoreCards:SuppressedStoreCards = new SuppressedStoreCards();
         if(data.hasOwnProperty("items"))
         {
            restoreConvertedCards("Store",1);
            if(profileManager.active.isMember)
            {
               restoreConvertedCards("Rental",2);
            }
            if(shellApi.adManager != null)
            {
               if(data.items.hasOwnProperty("Early"))
               {
                  itemData = data.items["Early"];
                  charLSO = ProxyUtils.as2lso;
                  for(itemNumber in itemData)
                  {
                     if(charLSO.data.currentcampaigns == null || charLSO.data.currentcampaigns.indexOf(itemNumber) != -1)
                     {
                        campaignItems.push(itemNumber);
                     }
                  }
               }
            }
         }
         return [storeItems,campaignItems];
      }
      
      private function updateItemManager(cardLists:Array) : void
      {
         var storeItems:Array = cardLists[0];
         var campaignItems:Array = cardLists[1];
         var itemManager:ItemManagerPop = shellApi.itemManager as ItemManagerPop;
         itemManager.restoreSet("store",storeItems);
         if(campaignItems.length)
         {
            itemManager.restoreSet("custom",campaignItems);
            (shellApi.siteProxy as DataStoreProxyPopBrowser).syncItemsToAS2LSO("custom");
         }
      }
   }
}

