package game.managers
{
   import com.poptropica.AppConfig;
   import game.data.ui.card.CardSet;
   import game.managers.ads.AdManager;
   import game.proxy.DataStoreRequest;
   import game.scene.template.ItemGroup;
   import game.scene.template.ui.CardGroupPop;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   
   public class ItemManagerPop extends ItemManager
   {
      
      public function ItemManagerPop()
      {
         super();
      }
      
      override protected function init() : void
      {
         addSet("custom");
         addSet("store");
      }
      
      override public function getItem(item:*, type:String = null, showCard:Boolean = false, showCompleteCallback:Function = null) : Boolean
      {
         var sceneManager:SceneManager = null;
         var cardGroup:CardGroupPop = null;
         if(!DataUtils.validString(type))
         {
            type = determineType(item);
         }
         if(type == "custom")
         {
            if(getSet("custom") == null)
            {
               addSet("custom");
            }
         }
         if(String(item).substr(0,5) == "item2")
         {
            item = String(item).substr(4);
         }
         trace("ItemManagerPop: getItem: " + item);
         if(!checkHas(item,type))
         {
            if(checkValidItem(item,type))
            {
               trace("ItemManagerPop: getItem valid: " + item);
               add(String(item),type);
               if(AppConfig.storeToExternal)
               {
                  if(!shellApi.profileManager.buildingProfile)
                  {
                     shellApi.siteProxy.store(DataStoreRequest.itemGainedStorageRequest(item,type));
                  }
               }
               shellApi.gameEventManager.trigger("getItem_" + item,type,false);
               shellApi.gameEventManager.trigger("gotItem_" + item,type,true);
               shellApi.gameEventManager.trigger("hasItem_" + item,type,true);
               shellApi.profileManager.inventoryType = type;
               shellApi.profileManager.active.newInventoryCard = true;
               if(!shellApi.profileManager.buildingProfile)
               {
                  shellApi.track("GotItem",item);
               }
               if(showCard)
               {
                  showItem(String(item),type,showCompleteCallback);
               }
               else if(AppConfig.adsActive && type == "custom")
               {
                  sceneManager = shellApi.getManager(SceneManager) as SceneManager;
                  cardGroup = sceneManager.currentScene.getGroupById("cardGroup") as CardGroupPop;
                  if(!cardGroup)
                  {
                     cardGroup = sceneManager.currentScene.addChildGroup(new shellApi.itemManager.cardGroupClass()) as CardGroupPop;
                  }
                  cardGroup.createCardItem("item" + item,type,false,(shellApi.adManager as AdManager).trackCardCollected);
               }
               return true;
            }
         }
         return false;
      }
      
      override public function showItem(itemId:String, type:String, transitionCompleteHandler:Function = null) : void
      {
         var sceneManager:SceneManager = shellApi.sceneManager;
         var itemGroup:ItemGroup = sceneManager.currentScene.getGroupById("itemGroup") as ItemGroup;
         if(!itemGroup)
         {
            itemGroup = sceneManager.currentScene.addChildGroup(new ItemGroup()) as ItemGroup;
         }
         if(AppConfig.adsActive && type == "custom")
         {
            itemGroup.showItem("item" + itemId,type,(shellApi.adManager as AdManager).trackCardCollected,transitionCompleteHandler);
         }
         else if(type == "store")
         {
            itemGroup.showItem("item" + itemId,type,null,transitionCompleteHandler);
         }
         else
         {
            itemGroup.showItem(itemId,type,null,transitionCompleteHandler);
         }
      }
      
      override public function checkValidItem(item:String, setId:String) : Boolean
      {
         var itemNum:Number = NaN;
         var numItems:int = 0;
         var i:int = 0;
         if(setId == "store")
         {
            return checkStore(item);
         }
         if(setId == "custom")
         {
            return checkCustom(item);
         }
         if(shellApi.island == setId)
         {
            numItems = int(validCurrentItems.length);
            for(i = 0; i < numItems; )
            {
               if(item == validCurrentItems[i])
               {
                  return true;
               }
               i++;
            }
            return false;
         }
         return true;
      }
      
      override public function determineType(item:String) : String
      {
         if(checkStore(item))
         {
            return "store";
         }
         if(checkCustom(item))
         {
            return "custom";
         }
         return shellApi.island;
      }
      
      private function checkStore(item:String) : Boolean
      {
         var itemNum:Number = Number(item);
         if(itemNum is Number)
         {
            if(itemNum >= 3000 && itemNum < 4000)
            {
               return true;
            }
         }
         return false;
      }
      
      private function checkCustom(item:String) : Boolean
      {
         var itemNum:Number = Number(item);
         if(itemNum is Number)
         {
            if(itemNum >= 2000 && itemNum < 3000)
            {
               return true;
            }
         }
         return false;
      }
      
      override protected function getSet(id:String, filterExpired:Boolean = false) : CardSet
      {
         var cardSet:CardSet = null;
         var i:int = 0;
         var j:int = 0;
         var url:String = null;
         for(i = 0; i < _cardSets.length; )
         {
            cardSet = _cardSets[i];
            if(cardSet.id == id)
            {
               if(filterExpired && PlatformUtils.isMobileOS && id == "custom")
               {
                  cardSet = cardSet.duplicate();
                  for(j = cardSet.cardIds.length - 1; j != -1; )
                  {
                     url = "data/items/limited/item" + cardSet.cardIds[j] + ".xml";
                     if(shellApi.fileManager.verifyFileLocation(url,true) == null)
                     {
                        trace("ItemManagerPop :: Campaign card not found in local storage: " + url);
                        cardSet.cardIds.splice(j,1);
                     }
                     j--;
                  }
               }
               return cardSet;
            }
            i++;
         }
         trace("Warning :: ItemManagerPop :: getSet : no CardSet found for id: " + id);
         return null;
      }
   }
}

