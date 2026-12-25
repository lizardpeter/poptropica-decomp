package game.managers.islandSetupCommands.browser
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.managers.ProfileManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.proxy.PopDataStoreRequest;
   import game.util.ArrayUtils;
   import game.util.ProxyUtils;
   
   public class GetIslandDataFromServer extends CommandStep
   {
      
      private var _profileData:ProfileData;
      
      private var _island:String;
      
      private var _shellApi:ShellApi;
      
      private var _newIsland:Boolean;
      
      public function GetIslandDataFromServer(profileData:ProfileData, island:String, shellApi:ShellApi, newIsland:Boolean)
      {
         super();
         _profileData = profileData;
         _island = island;
         _shellApi = shellApi;
         _newIsland = newIsland;
      }
      
      override public function execute() : void
      {
         if(_newIsland && null != _profileData.login && !_profileData.isGuest && _island != "Custom")
         {
            checkForAS2IslandDataFromServer();
         }
         else
         {
            super.complete();
         }
      }
      
      private function checkForAS2IslandDataFromServer() : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.islandInfoRetrievalRequest([_island],true);
         req.requestTimeoutMillis = 1000;
         (_shellApi.siteProxy as IDataStore2).call(req,resetAS2IslandData);
      }
      
      private function resetAS2IslandData(result:PopResponse) : void
      {
         var as2Island:String = null;
         if(result.succeeded)
         {
            ArrayUtils.traceObject(result.data,"GetIslandDataFromServer :: AS2 Island Info : ");
            if(result.data != null && result.data.hasOwnProperty("events") != null)
            {
               as2Island = ProxyUtils.convertIslandToAS2Format(_island);
               if(result.data.events.hasOwnProperty(as2Island))
               {
                  if(result.data.events[as2Island])
                  {
                     trace(this,":: resetAS2IslandData :: events for AS2 island found.");
                     _shellApi.resetIsland(_island,restoreIslandDataFromServer,true);
                     return;
                  }
               }
            }
            trace(this,":: resetAS2IslandData :: NO events for AS2 island found.");
         }
         else
         {
            trace("GetIslandDataFromServer::resetAS2IslandData() NO REPLY was received after one second",result);
         }
         restoreIslandDataFromServer();
      }
      
      private function restoreIslandDataFromServer(... args) : void
      {
         trace(this,":: restoreIslandDataFromServer.");
         var req:DataStoreRequest = PopDataStoreRequest.islandInfoRetrievalRequest([_island]);
         req.requestTimeoutMillis = 1000;
         (_shellApi.siteProxy as IDataStore2).call(req,saveIslandDataFromServer);
      }
      
      private function saveIslandDataFromServer(result:PopResponse) : void
      {
         var islandServerFormat:String = null;
         var event:String = null;
         var n:int = 0;
         var allIslandItems:* = undefined;
         var itemId:String = null;
         var allPhotos:Array = null;
         var values:* = undefined;
         var value:* = undefined;
         var currentIslandInventory:Array = [];
         var currentIslandEvents:Array = [];
         var profileManager:ProfileManager = _shellApi.profileManager;
         if(result.succeeded)
         {
            islandServerFormat = ProxyUtils.convertIslandToServerFormat(_island);
            ArrayUtils.traceObject(result.data,"GetIslandDataFromServer :: AS3 Island Info : ");
            if(result.data)
            {
               if(result.data.hasOwnProperty("error"))
               {
                  if(result.error)
                  {
                     trace("GetIslandDataFromServer :: island info error",JSON.stringify(result));
                  }
               }
               trace("GetIslandDataFromServer :: Saving island data for " + _island);
               if(result.data.hasOwnProperty("events"))
               {
                  if(result.data.events.hasOwnProperty(islandServerFormat))
                  {
                     currentIslandEvents = result.data.events[islandServerFormat];
                     for(n = 0; n < currentIslandEvents.length; )
                     {
                        event = currentIslandEvents[n];
                        currentIslandEvents[n] = event.slice((_island + "_").length);
                        if(currentIslandEvents[n] == "as3_started")
                        {
                           currentIslandEvents[n] = "started";
                        }
                        n++;
                     }
                     trace("GetIslandDataFromServer :: Adding events for : " + _island + " : " + currentIslandEvents);
                  }
                  if(currentIslandEvents.indexOf("started") < 0)
                  {
                     _shellApi.completeEvent("started");
                     _shellApi.siteProxy.store(DataStoreRequest.islandStartStorageRequest(_island));
                  }
               }
               if(result.data.hasOwnProperty("items"))
               {
                  if(result.data.items.hasOwnProperty(islandServerFormat))
                  {
                     if(ProxyUtils.idToItemMap[_island])
                     {
                        allIslandItems = result.data.items[islandServerFormat];
                        for(var item in allIslandItems)
                        {
                           trace("GetIslandDataFromServer :: Looking up item int : " + item);
                           if(ProxyUtils.idToItemMap[_island].hasOwnProperty(item))
                           {
                              itemId = String(ProxyUtils.idToItemMap[_island][item]);
                              currentIslandEvents.push("gotItem_" + itemId);
                              if(Number(allIslandItems[item]) == 1)
                              {
                                 currentIslandEvents.push("hasItem_" + itemId);
                                 currentIslandInventory.push(itemId);
                              }
                           }
                        }
                        trace("GetIslandDataFromServer :: Adding items for : " + _island + " : " + currentIslandInventory);
                     }
                     else
                     {
                        trace("Error : GetIslandDataFromServer :: No items map found for: " + _island);
                     }
                  }
                  else
                  {
                     trace("GetIslandDataFromServer :: No items for island (Server Format): " + islandServerFormat);
                  }
               }
               else
               {
                  trace("GetIslandDataFromServer :: No items data");
               }
               if(result.data.hasOwnProperty("photos"))
               {
                  if(result.data.photos.hasOwnProperty(islandServerFormat))
                  {
                     allPhotos = result.data.photos[islandServerFormat];
                     _profileData.photos[_island] = allPhotos;
                     trace("GetIslandDataFromServer :: Added photos for : " + islandServerFormat + " : " + allPhotos);
                  }
               }
               if(result.data.hasOwnProperty("fields"))
               {
                  try
                  {
                     values = result.data.fields;
                     for(var key in values)
                     {
                        value = values[key];
                        value = JSON.parse(value);
                        _profileData.setUserField(key,value,_island);
                     }
                  }
                  catch(error:Error)
                  {
                     trace("GetIslandDataFromServer :: UserField object is invalid somehow.");
                  }
                  trace("TESTING :: GetIslandDataFromServer :: got userfields: " + result.data.fields);
               }
            }
            else
            {
               trace("WARNING :: GetIslandDataFromServer :: results contained no data.");
            }
         }
         else
         {
            trace("GetIslandDataFromServer::saveIslandDataFromServer() NO REPLY was received after one second",result);
         }
         _profileData.items[_island] = currentIslandInventory;
         _profileData.events[_island] = currentIslandEvents;
         profileManager.save();
         super.complete();
      }
   }
}

