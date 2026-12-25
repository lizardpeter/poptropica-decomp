package com.poptropica.shells.browser.steps
{
   import com.poptropica.AppConfig;
   import engine.managers.FileManager;
   import game.data.PlayerLocation;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.managers.ItemManager;
   import game.managers.ProfileManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.proxy.PopDataStoreRequest;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.util.DataUtils;
   import game.util.ProxyUtils;
   
   public class BrowserStepGetPlayerData extends ShellStep
   {
      
      private var islandsVisited:Array = [];
      
      private var numFilesCached:uint = 0;
      
      public function BrowserStepGetPlayerData()
      {
         super();
         stepDescription = "Gathering remote profile data";
      }
      
      override protected function build() : void
      {
         var req:DataStoreRequest = null;
         if(shellApi.profileManager.active.isGuest)
         {
            built();
         }
         if(shellApi.networkAvailable() && AppConfig.retrieveFromExternal)
         {
            trace("BrowserShell :: BrowserStepGetPlayerData :: network IS available, retrieve player look and name from server.");
            req = PopDataStoreRequest.avatarDataRetrievalRequest();
            req.requestTimeoutMillis = 1000;
            (shellApi.siteProxy as IDataStore2).call(req,onEmbedInfo);
            req = DataStoreRequest.islandCompletionsRetrievalRequest();
            (shellApi.siteProxy as IDataStore2).call(req,onIslandCompletions);
         }
         else
         {
            trace("BrowserShell :: BrowserStepGetPlayerData :: network NOT available, cannot retrieve player look and name from server.");
            built();
         }
      }
      
      private function onEmbedInfo(response:PopResponse) : void
      {
         (shellApi.siteProxy as DataStoreProxyPopBrowser).onEmbedInfo(response);
      }
      
      private function onIslandCompletions(response:PopResponse) : void
      {
         if(!response.succeeded)
         {
            trace("BrowserStepGetPlayerData::onIslandCompletions()",response.error);
         }
         var req:DataStoreRequest = DataStoreRequest.lastScenesRetrievalRequest();
         (shellApi.siteProxy as IDataStore2).call(req,onLastScenes);
      }
      
      private function onLastScenes(response:PopResponse) : void
      {
         var scenes:Array = null;
         var profileManager:ProfileManager = null;
         var profile:ProfileData = null;
         var islandName:String = null;
         var initializer:Object = null;
         var i:int = 0;
         var islandIsAS3:Boolean = false;
         var isInvalid:Boolean = false;
         trace("BrowserStepGetPlayerData::onLastScenes()",response);
         if(response.succeeded)
         {
            scenes = response.data.scenes;
            trace(JSON.stringify(scenes));
            profileManager = shellApi.profileManager;
            profile = profileManager.active;
            for(i = 0; i < scenes.length; )
            {
               islandIsAS3 = "_as3" == (scenes[i].island as String).slice(-4);
               islandName = translateIslandName(scenes[i].island);
               islandName = islandName.substr(0,1).toLowerCase() + islandName.substr(1);
               isInvalid = shellApi.sceneManager.gameData.islands.indexOf(islandName) == -1;
               if(!(isInvalid || "hub" == islandName))
               {
                  initializer = {
                     "type":2,
                     "island":islandName,
                     "scene":ProxyUtils.getSceneClassName(scenes[i].scene,islandName),
                     "locX":scenes[i].x,
                     "locY":scenes[i].y,
                     "direction":scenes[i].direction
                  };
                  if(!islandIsAS3)
                  {
                     initializer.type = 1;
                     initializer.scene = scenes[i].scene;
                  }
                  profile.lastScene[islandName] = PlayerLocation.instanceFromInitializer(initializer);
                  islandsVisited.push(scenes[i].island);
                  shellApi.fileManager.cacheFile(shellApi.dataPrefix + "scenes/" + islandName + "/island.xml",onCacheReady);
               }
               i++;
            }
            profileManager.save();
            if(0 == islandsVisited.length)
            {
               built();
            }
         }
         else
         {
            trace(response.error);
         }
      }
      
      private function onCacheReady(... args) : void
      {
         if(++numFilesCached == islandsVisited.length)
         {
            shellApi.siteProxy.call(PopDataStoreRequest.islandInfoRetrievalRequest(islandsVisited,true),onIslandInfo);
         }
      }
      
      private function onIslandInfo(response:PopResponse) : void
      {
         var fileManager:FileManager = null;
         var profileManager:ProfileManager = null;
         var profile:ProfileData = null;
         var i:int = 0;
         var islandNameServer:String = null;
         var islandIsAS2:Boolean = false;
         var AS3IslandName:String = null;
         var prefixLength:int = 0;
         var serverEventList:Array = null;
         var eventList:Array = null;
         var eventServer:String = null;
         var itemManager:ItemManager = null;
         var islandXML:XML = null;
         var itemMap:XMLList = null;
         var itemList:Array = null;
         var itemCodes:Array = null;
         var itemData:Object = null;
         var itemName:String = null;
         var filteredItems:Array = null;
         trace("BrowserStepGetPlayerData::onIslandInfo()",response);
         trace(JSON.stringify(response.data));
         if(response.succeeded)
         {
            if(response.data)
            {
               fileManager = shellApi.fileManager;
               profileManager = shellApi.profileManager;
               profileManager.buildingProfile = true;
               profile = profileManager.active;
               if(response.data.hasOwnProperty("events"))
               {
                  for(islandNameServer in response.data.events)
                  {
                     islandIsAS2 = islandNameServer.substr(-4) != "_as3";
                     AS3IslandName = translateIslandName(islandNameServer);
                     prefixLength = islandIsAS2 ? islandNameServer.length + 1 : AS3IslandName.length + 1;
                     trace("Events received for",AS3IslandName,"which was",islandNameServer);
                     serverEventList = response.data.events[islandNameServer];
                     eventList = [];
                     for(i = 0; i < serverEventList.length; )
                     {
                        eventServer = serverEventList[i] as String;
                        if(eventServer.substr(0,prefixLength) == AS3IslandName.toLowerCase() + "_")
                        {
                           eventServer = eventServer.substr(prefixLength);
                        }
                        if("as3_" == eventServer.substr(0,4))
                        {
                           eventServer = eventServer.substr(4);
                        }
                        eventList.push(eventServer);
                        i++;
                     }
                     AS3IslandName = AS3IslandName.substr(0,1).toLowerCase() + AS3IslandName.substr(1);
                     profile.events[AS3IslandName] = mergeArrays(profile.events[AS3IslandName],eventList);
                  }
                  this.shellApi.gameEventManager.restore(profile.events);
               }
               itemManager = shellApi.itemManager as ItemManager;
               if(response.data.hasOwnProperty("items"))
               {
                  for(islandNameServer in response.data.items)
                  {
                     islandIsAS2 = islandNameServer.substr(-4) != "_as3";
                     AS3IslandName = translateIslandName(islandNameServer);
                     AS3IslandName = AS3IslandName.substr(0,1).toLowerCase() + AS3IslandName.substr(1);
                     islandXML = fileManager.getFile(fileManager.dataPrefix + "scenes/" + AS3IslandName + "/island.xml",true);
                     if(null == islandXML)
                     {
                        trace("No XML found for island",islandNameServer);
                     }
                     else
                     {
                        itemMap = islandXML.itemIdMap;
                        prefixLength = islandIsAS2 ? islandNameServer.length + 1 : AS3IslandName.length + 1;
                        itemList = [];
                        itemCodes = [];
                        if(0 < itemMap.children().length())
                        {
                           itemData = response.data.items[islandNameServer];
                           for(var itemCode:String in itemData)
                           {
                              itemName = itemNameFromID(itemCode,itemMap.children());
                              if(itemName)
                              {
                                 itemList.push(itemName);
                                 itemCodes.push(itemData[itemCode]);
                              }
                              else
                              {
                                 trace("BrowserStepGetPlayerData::onIslandInfo() WARNING: could not look up name of item with ID",itemCode);
                              }
                           }
                        }
                        filteredItems = generateEventsForItems(AS3IslandName,itemList,itemCodes);
                        profile.items[AS3IslandName] = mergeArrays(profile.items[AS3IslandName],filteredItems);
                     }
                  }
                  this.shellApi.itemManager.restoreSets(profile.items);
               }
               profileManager.buildingProfile = false;
               shellApi.saveGame();
            }
            else
            {
               trace("BrowserStepGetPlayerData::onIslandInfo() WARNING: bulk island info contained no data");
            }
         }
         else
         {
            trace("BrowserStepGetPlayerData::onIslandInfo() WARNING: couldn\'t retrieve bulk island info.",response.error);
         }
         built();
      }
      
      private function generateEventsForItems(islandName:String, items:Array, codes:Array) : Array
      {
         var i:int = 0;
         var theItem:String = null;
         var theCode:String = null;
         var theItems:Array = [];
         if(items.length != codes.length)
         {
            trace("ERROR: we have",items.length,"items and",codes.length,"codes. And that just ain\'t right.");
            return theItems;
         }
         for(i = 0; i < items.length; )
         {
            theItem = items[i];
            if(isNaN(parseInt(theItem)))
            {
               theCode = codes[i];
               shellApi.getItem(theItem,islandName);
               if(theCode == "0")
               {
                  shellApi.removeItem(theItem,islandName);
               }
               else
               {
                  theItems.push(theItem);
               }
            }
            i++;
         }
         return theItems;
      }
      
      private function itemNameFromID(ID:String, mapItems:XMLList) : String
      {
         var numericID:Number = DataUtils.getNumber(ID);
         if(!isNaN(numericID))
         {
            if(1999 < numericID && 3000 > numericID)
            {
               return ID;
            }
         }
         for each(var mapItem:XML in mapItems)
         {
            if(mapItem.text() == ID)
            {
               return mapItem.attribute("id");
            }
         }
         return null;
      }
      
      private function translateIslandName(serverName:String) : String
      {
         var s:String = serverName.toLowerCase();
         if("_as3" == serverName.substr(-4))
         {
            s = s.slice(0,-4);
         }
         return ProxyUtils.AS3IslandNameFromAS2IslandName(s);
      }
      
      private function mergeArrays(a1:Array, a2:Array) : Array
      {
         var i:int = 0;
         if(null == a1)
         {
            return a2 ? a2 : [];
         }
         if(null == a2)
         {
            return a1;
         }
         var merged:Array = a1.concat(a2);
         var valueSet:Object = {};
         var numValues:int = int(merged.length);
         for(i = 0; i < numValues; )
         {
            valueSet[merged[i]] = 1;
            i++;
         }
         var result:Array = [];
         for(var p:String in valueSet)
         {
            result.push(p);
         }
         return result;
      }
   }
}

