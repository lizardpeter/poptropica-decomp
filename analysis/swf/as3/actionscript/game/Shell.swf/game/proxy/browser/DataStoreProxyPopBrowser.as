package game.proxy.browser
{
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import flash.utils.Dictionary;
   import game.data.CommunicationData;
   import game.data.PlayerLocation;
   import game.data.character.LookData;
   import game.data.character.PartDefaults;
   import game.data.comm.PopResponse;
   import game.data.profile.MembershipStatus;
   import game.data.profile.ProfileData;
   import game.data.profile.TribeData;
   import game.data.ui.card.CardSet;
   import game.managers.GatewayManager;
   import game.managers.ProfileManager;
   import game.managers.SceneManager;
   import game.managers.WallClock;
   import game.proxy.DataStoreProxyPop;
   import game.proxy.DataStoreRequest;
   import game.scene.template.SceneUIGroup;
   import game.util.Base64;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.ProxyUtils;
   import game.util.StringUtil;
   import game.util.TribeUtils;
   import game.util.Utils;
   
   public class DataStoreProxyPopBrowser extends DataStoreProxyPop
   {
      
      public static const RESET_AS2_ISLAND:Boolean = true;
      
      public static const RESET_AS3_ISLAND:Boolean = false;
      
      public static const LOOKCLOSET_META_ITEM_ID:uint = 5020;
      
      private var _campaignCallback:Function;
      
      public function DataStoreProxyPopBrowser()
      {
         super();
      }
      
      private function get memberStatusURL() : String
      {
         return commData.memberStatusURL;
      }
      
      private function get embedInfoURL() : String
      {
         return commData.embedInfoURL;
      }
      
      private function get changeLookURL() : String
      {
         return commData.changeLookURL;
      }
      
      private function get changePasswordURL() : String
      {
         return commData.changePasswordURL;
      }
      
      private function get playerCreditsURL() : String
      {
         return commData.playerCreditsURL;
      }
      
      override public function init(commData:CommunicationData) : void
      {
         _gatewayManager = new GatewayManager(shellApi);
         _commConfig = commData;
         this.checkTransitToken();
         super.requestSecureHost();
      }
      
      override public function call(transactionData:DataStoreRequest, callback:Function = null) : int
      {
         var args:Object = null;
         var waitTime:uint = uint(transactionData.hasOwnProperty("requestTimeoutMillis") ? transactionData.requestTimeoutMillis : 0);
         if(1 == transactionData.requestType)
         {
            switch(transactionData.dataDescriptor)
            {
               case 2:
                  savePlayerLook(transactionData.requestData.look,callback);
                  return 0;
               case 15:
                  return completeEvent(transactionData.requestData.events,transactionData.requestData.islandName,callback);
               case 16:
                  return deleteEvent(transactionData.requestData.events,transactionData.requestData.islandName,callback);
               case 8:
                  return setUserField(transactionData.requestData.fieldID,transactionData.requestData.fieldValue,transactionData.requestData.islandName,callback);
               case 7:
                  return storeSceneVisit(transactionData.requestData.scene,transactionData.requestData.playerX,transactionData.requestData.playerY,transactionData.requestData.playerDirection,callback);
               case 4:
                  saveLookToCloset(transactionData.requestData.lookData,callback);
                  return 0;
               case 5:
                  deleteLookFromCloset(transactionData.requestData.lookItemID,callback);
                  return 0;
               case 6:
                  takePhoto(transactionData.requestData.photoID,transactionData.requestData.setID,transactionData.requestData.lookData);
                  return 0;
               case 13:
                  return getItem(transactionData.requestData.itemName,transactionData.requestData.itemType,callback);
               case 14:
                  return removeItem(transactionData.requestData.itemName,transactionData.requestData.itemType,callback);
               case 11:
                  return completedIsland(transactionData.requestData.islandName,callback);
               case 31:
                  changePassword(transactionData.requestData.login,transactionData.requestData.pass_hash,transactionData.requestData.pass_hash_new,callback);
                  return 0;
               case 32:
                  if("insertParentEmail" == transactionData.requestData.action)
                  {
                     setParentalEmail(transactionData.requestData.parent_email,callback);
                     return 0;
                  }
                  return -1;
               case 34:
                  saveHighScore(transactionData.requestData.game,transactionData.requestData.score,callback);
                  return 0;
               default:
                  args = extractStorageArgs(transactionData);
                  if(!args.methodArg)
                  {
                     return super.call(transactionData,callback);
                  }
            }
         }
         else if(2 == transactionData.requestType)
         {
            switch(transactionData.dataDescriptor)
            {
               case 104:
                  getMemberStatus(callback);
                  return 0;
               case 32:
                  if("hasParentEmail" == transactionData.requestData.action)
                  {
                     getParentalEmailStatus(callback);
                     return 0;
                  }
                  return -1;
               case 33:
                  getPlayerCredits(transactionData.requestData.limit,transactionData.requestData.offset,callback);
                  return 0;
               case 131:
                  if(!transactionData.requestData)
                  {
                     transactionData.requestData = new URLVariables();
                  }
                  if(!transactionData.requestData.hasOwnProperty("lookupUser"))
                  {
                     transactionData.requestData.lookupUser = activeProfile.login;
                  }
                  args = extractRetrievalArgs(transactionData);
                  break;
               case 3:
                  getClosetLooks(transactionData.requestData.numLooks,transactionData.requestData.offset,callback);
                  return 0;
               case 8:
                  if(transactionData.requestData.fieldID)
                  {
                     return getUserField(transactionData.requestData.fieldID,transactionData.requestData.islandName,callback);
                  }
                  if(transactionData.requestData.fieldIDs)
                  {
                     return getUserFields(transactionData.requestData.fieldIDs,transactionData.requestData.islandName,callback);
                  }
                  break;
               default:
                  args = extractRetrievalArgs(transactionData);
                  if(!args.methodArg)
                  {
                     return super.call(transactionData,callback);
                  }
            }
         }
         else
         {
            trace("DataStoreProxy::call() Unknown requestType",transactionData.requestType);
         }
         return args && args.methodArg ? sendToGatewayWithTimeout(args.methodArg,args.payloadArg,callback,waitTime) : -1;
      }
      
      override protected function extractStorageArgs(transactionData:DataStoreRequest) : Object
      {
         var payloadObj:Object = null;
         var data:URLVariables = transactionData.requestData;
         var args:Object = {
            "methodArg":null,
            "payloadArg":null
         };
         var payload:Array = [];
         switch(int(transactionData.dataDescriptor) - 10)
         {
            case 0:
               if(activeProfile.isGuest)
               {
                  return -1;
               }
               shellApi.track("IslandStarted",shellApi.island,null,"IslandEvent");
               args.methodArg = "startedIslands";
               payloadObj = {};
               payloadObj[transactionData.requestData.islandName] = Math.round(new Date().time / 1000);
               args.payloadArg = payloadObj;
               break;
            case 2:
               args.methodArg = "resetIsland";
               args.payloadArg = data.islandName;
               break;
            case 8:
               args.methodArg = "setPlayerFields";
               payload["musicVolume"] = data.musicVolume;
               payload["effectsVolume"] = data.sfxVolume;
               payload["dialogSpeed"] = data.dialogSpeed;
               payload["qualityLevel"] = data.qualityLevel;
               args.payloadArg = payload;
               break;
            default:
               args = super.extractStorageArgs(transactionData);
         }
         return args;
      }
      
      override protected function extractRetrievalArgs(transactionData:DataStoreRequest) : Object
      {
         var data:URLVariables = transactionData.requestData;
         var args:Object = {
            "methodArg":null,
            "payloadArg":null
         };
         var payload:Array = [];
         switch(transactionData.dataDescriptor)
         {
            case 1:
               args.methodArg = "getServerStatus";
               break;
            case 133:
               args.methodArg = "getIslandInfo";
               args.payloadArg = data.islands;
               break;
            case 134:
               args.methodArg = "getLastScene";
               break;
            case 9:
               args.methodArg = "getPlayerFields";
               args.payloadArg = ["Tribe"];
               break;
            case 18:
               args.methodArg = "getPlayerFields";
               args.payloadArg = ["musicVolume","effectsVolume","dialogSpeed","qualityLevel"];
               break;
            default:
               args = super.extractRetrievalArgs(transactionData);
         }
         return args;
      }
      
      protected function getMemberStatus(callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         var response:PopResponse = null;
         callback = Command.create(onMemberStatus,callback);
         if(gatewayManager)
         {
            postVars = new URLVariables();
            gatewayManager.makeAuthorizedConnection(secureHost + memberStatusURL,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            callback.apply(null,[response]);
         }
      }
      
      public function onMemberStatus(response:PopResponse, callback:Function = null) : void
      {
         if(!response.succeeded)
         {
            trace("SiteProxy::onMemberStatus():",response.toString());
         }
         activeProfile.memberStatus = MembershipStatus.instanceFromURLVariables(response.data as URLVariables);
         if(callback != null)
         {
            callback();
         }
      }
      
      protected function changePassword(login:String, pass_hash:String, pass_hash_new:String, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         if(!callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables();
            postVars.login = login;
            postVars.pass_hash = pass_hash;
            postVars.pass_hash_new = pass_hash_new;
            gatewayManager.makeConnection(secureHost + changePasswordURL,postVars,callback);
         }
         else
         {
            respondWithRegrets("gateway manager is null",callback);
         }
      }
      
      protected function getParentalEmailStatus(callback:Function = null) : void
      {
         if(!callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            gatewayManager.makeAuthorizedConnection(secureHost + commData.parentalEmailURL,new URLVariables("action=hasParentEmail"),callback);
         }
         else
         {
            respondWithRegrets("gateway manager is null",callback);
         }
      }
      
      protected function setParentalEmail(newEmail:String, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         if(!callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables("action=insertParentEmail");
            postVars.parent_email = newEmail;
            gatewayManager.makeAuthorizedConnection(secureHost + commData.parentalEmailURL,postVars,callback);
         }
         else
         {
            respondWithRegrets("gateway manager is null",callback);
         }
      }
      
      protected function getPlayerCredits(limit:uint, offset:uint, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         var response:PopResponse = null;
         if(!callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables();
            postVars.limit = limit;
            postVars.offset = offset;
            postVars.name = activeProfile.login;
            gatewayManager.makeAuthorizedConnection(secureHost + commData.playerCreditsURL,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            callback.apply(null,[response]);
         }
      }
      
      protected function saveHighScore(gameName:String, score:String, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         if(!callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables("game=" + gameName + "&score=" + score);
            gatewayManager.makeAuthorizedConnection(secureHost + commData.highScoreURL,postVars,callback);
         }
         else
         {
            respondWithRegrets("gateway manager is null",callback);
         }
      }
      
      protected function savePlayerLook(lookString:String, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         var response:PopResponse = null;
         if(!callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables();
            postVars.look = lookString;
            gatewayManager.makeAuthorizedConnection(secureHost + changeLookURL,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            callback.apply(null,[response]);
         }
      }
      
      public function onEmbedInfo(response:PopResponse) : void
      {
         var lookString:String = null;
         var firstName:String = null;
         var lastName:String = null;
         var summary:String = "Error retrieving embedInfo";
         if(response.succeeded)
         {
            if(response.data)
            {
               if(response.data.error)
               {
                  summary = "Error from server: " + response.data.error;
               }
               else
               {
                  lookString = response.data.look;
                  if(response.data.hasOwnProperty("fname"))
                  {
                     firstName = response.data.fname;
                  }
                  else if(response.data.hasOwnProperty("first_name"))
                  {
                     firstName = response.data.first_name;
                  }
                  if(response.data.hasOwnProperty("lname"))
                  {
                     lastName = response.data.lname;
                  }
                  else if(response.data.hasOwnProperty("last_name"))
                  {
                     lastName = response.data.last_name;
                  }
                  summary = "Success retrieving embedInfo:" + response.data.toString();
               }
            }
         }
         else
         {
            summary += ": " + response.error;
         }
         activeProfile.avatarFirstName = DataUtils.useString(firstName,activeProfile.avatarFirstName);
         activeProfile.avatarLastName = DataUtils.useString(lastName,activeProfile.avatarLastName);
         if(lookString != null)
         {
            activeProfile.look = _lookConverter.playerLookFromLookString(shellApi,lookString,null,partKeyLibrary,activeProfile);
         }
         trace(this," ::onEmbedInfo : summary: " + summary);
      }
      
      public function partiallyRegisterPlayerThenLoadAS2(destSpec:Object) : void
      {
         var response:PopResponse = null;
         var pd:ProfileData = ProfileManager(shellApi.getManager(ProfileManager)).active;
         var postVars:URLVariables = new URLVariables();
         postVars.fname = pd.avatarFirstName;
         postVars.lname = pd.avatarLastName;
         postVars.look = _lookConverter.getLookString(shellApi.player);
         postVars.age = pd.age;
         postVars.gender = pd.gender;
         if(gatewayManager)
         {
            gatewayManager.makeConnection(secureHost + commData.partialRegistrationURL,postVars,Command.create(onPartialRegistration,pd.login,destSpec));
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            onPartialRegistration(response);
         }
      }
      
      private function onPartialRegistration(response:PopResponse, oldLogin:String = "", as2Spec:Object = null) : void
      {
         var profileManager:ProfileManager = null;
         var as2Char:SharedObject = null;
         if(response.succeeded)
         {
            if(oldLogin)
            {
               profileManager = shellApi.profileManager;
               profileManager.cloneProfile(oldLogin,response.data.login);
               profileManager.clear(oldLogin);
            }
            if(response.data)
            {
               as2Char = ProxyUtils.getAS2LSO("Char");
               as2Char.data.login = response.data.login;
               as2Char.flush();
            }
            if(as2Spec)
            {
               loadAS2Section(as2Spec.section,as2Spec.island,as2Spec.scene,as2Spec.x + "," + as2Spec.y);
            }
         }
      }
      
      protected function getClosetLooks(numLooks:uint, offset:uint, callback:Function = null) : void
      {
         var response:PopResponse = null;
         var postVars:URLVariables = new URLVariables();
         postVars.look_types_array = 5020;
         postVars.quantity = numLooks;
         postVars.offset = offset;
         if(gatewayManager)
         {
            gatewayManager.makeAuthorizedConnection(secureHost + commData.getClosetLooksURL,postVars,Command.create(onClosetLooksReceived,callback));
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            if(Boolean(callback))
            {
               callback(response);
            }
            else
            {
               tracePopResponse(response,"SiteProxy::getClosetLooks():");
            }
         }
      }
      
      private function onClosetLooksReceived(response:PopResponse, callback:Function) : void
      {
         var lookStrings:Object = null;
         var theData:Object = null;
         trace(this," :: onClosetLooksReceived():",response.toString());
         var lookDatas:Array = [];
         if(response.succeeded)
         {
            if(response.data)
            {
               trace(this," :: onClosetLooksReceived() : data received");
               lookStrings = JSON.parse(response.data.json);
               for(var itemID:String in lookStrings)
               {
                  theData = {};
                  theData[itemID] = _lookConverter.lookDataFromLookString(lookStrings[itemID][0]);
                  lookDatas.push(theData);
               }
               response.data = new URLVariables();
               response.data.closetLooks = lookDatas;
            }
            else
            {
               trace(this," :: onClosetLooksReceived() : Although the request succeeded, the response contained no data. Go figure.");
            }
         }
         else
         {
            trace(this," :: onClosetLooksReceived() : Better luck next time, that response failed");
         }
         if(Boolean(callback))
         {
            callback(response);
         }
         else
         {
            tracePopResponse(response," DataStoreProxyPopBrowser :: onClosetLooksReceived() : has no callback for");
         }
      }
      
      protected function saveLookToCloset(lookData:LookData = null, callback:Function = null) : void
      {
         var response:PopResponse = null;
         var lookString:String = lookData != null ? _lookConverter.getLookStringFromLookData(lookData) : _lookConverter.assertLookString(shellApi);
         if("" == lookString)
         {
            throw new Error("SiteProxy::saveLookToCloset(): Could not get player\'s look string");
         }
         var postVars:URLVariables = new URLVariables();
         postVars.look = lookString;
         postVars.look_type = 5020;
         if(callback == null)
         {
            callback = this.onLookSavedToCloset;
         }
         if(gatewayManager)
         {
            gatewayManager.makeAuthorizedConnection(secureHost + commData.saveClosetLookURL,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.data = new URLVariables("look=" + lookString);
            response.error = "gateway manager is null";
            callback(response);
         }
      }
      
      private function onLookSavedToCloset(response:PopResponse) : void
      {
         trace(this," :: onLookSavedToCloset :  PopResponse:",response.data.answer,response.succeeded,response.status,response.error,response.toString());
         if(response.status != 36)
         {
            if(response.status != 41)
            {
               if(response.status != 22)
               {
                  this.shellApi.saveGame();
               }
            }
         }
      }
      
      protected function deleteLookFromCloset(lookItemID:String, callback:Function = null) : void
      {
         var response:PopResponse = null;
         var postVars:URLVariables = new URLVariables();
         postVars.look_item_id = lookItemID;
         if(gatewayManager)
         {
            gatewayManager.makeAuthorizedConnection(secureHost + commData.deleteClosetLookURL,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.data = new URLVariables("lookItemID=" + lookItemID);
            response.error = "gateway manager is null";
         }
         if(response)
         {
            if(Boolean(callback))
            {
               callback(response);
            }
            else
            {
               tracePopResponse(response,"SiteProxy::deleteLookFromCloset():");
            }
         }
      }
      
      protected function takePhoto(photoID:String, setId:String, lookData:LookData = null) : void
      {
         var response:PopResponse = null;
         var lookString:String = null;
         var pd:PartDefaults = null;
         var postVars:URLVariables = new URLVariables();
         if(lookData != null)
         {
            lookString = _lookConverter.getLookStringFromLookData(lookData);
         }
         else
         {
            lookString = _lookConverter.assertLookString(shellApi);
         }
         if("" == lookString)
         {
            pd = new PartDefaults();
            lookString = _lookConverter.getLookStringFromLookData(pd.randomLookData());
         }
         postVars.look = lookString;
         postVars.look_item_id = photoID;
         if(activeProfile.isGuest)
         {
            trace(this," :: takePhoto : When a guest is photographed, the photoID (" + photoID + " in this case) is appended to the photos Array in the guest\'s \'Char\' LSO.");
            syncPhotoToAS2LSO(photoID);
            response = new PopResponse(7);
            response.data = new URLVariables("answer=ok&look_item_id=" + photoID);
            onPhotoTaken(response);
         }
         else if(gatewayManager)
         {
            gatewayManager.makeAuthorizedConnection(secureHost + commData.takePhotoURL,postVars,onPhotoTaken);
         }
         else
         {
            response = new PopResponse(22);
            response.data = new URLVariables("look_item_id=" + photoID);
            response.error = "gateway manager is null";
            onPhotoTaken(response);
         }
      }
      
      private function onPhotoTaken(response:PopResponse) : void
      {
         var photoID:String = null;
         var _loc3_:uint = 0;
         _loc3_ = 12003;
         if(response.data)
         {
            if(response.data.vars)
            {
               photoID = response.data.vars.look_item_id;
               if(photoID)
               {
                  shellApi.logWWW("onPhotoTaken():",response.toString(),"for photo id",photoID);
                  if(response.error)
                  {
                  }
               }
               saveFeedItem(_loc3_);
            }
         }
      }
      
      private function saveFeedItem(itemID:uint, callback:Function = null) : void
      {
         var response:PopResponse = null;
         var pd:PartDefaults = null;
         var postVars:URLVariables = new URLVariables();
         var lookString:String = _lookConverter.assertLookString(shellApi);
         if("" == lookString)
         {
            pd = new PartDefaults();
            lookString = _lookConverter.getLookStringFromLookData(pd.randomLookData());
         }
         postVars.look = lookString;
         postVars.look_item_id = itemID;
         if(gatewayManager)
         {
            gatewayManager.makeAuthorizedConnection(secureHost + commData.saveFeedItemURL,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
         }
         if(response)
         {
            if(Boolean(callback))
            {
               callback(response);
            }
            else
            {
               tracePopResponse(response,"SiteProxy::saveLookToCloset():");
            }
         }
      }
      
      protected function getServerStatus(callback:Function) : int
      {
         if(activeProfile.isGuest)
         {
            trace(this," :: getServerStatus : Won\'t check server status for a guest");
            return -1;
         }
         return sendToGateway("getServerStatus",null,callback);
      }
      
      protected function storeSceneVisit(scene:Scene, playerX:Number, playerY:Number, playerDirection:String, callback:Function = null) : int
      {
         Utils.overlayObjectProperties({
            "prevSection":"gameplay",
            "prevScene":ClassUtils.getNameByObject(scene),
            "prevX":playerX,
            "prevY":playerY,
            "prevDir":playerDirection
         },outboundToken);
         var islandName:String = ProxyUtils.convertIslandToServerFormat(shellApi.island);
         var sceneName:String = ProxyUtils.convertSceneToServerFormat(scene);
         var payload:Array = [];
         payload["island"] = islandName;
         payload["scene"] = sceneName;
         payload["x"] = playerX;
         payload["y"] = playerY;
         payload["direction"] = "left" == playerDirection ? "L" : "R";
         shellApi.logWWW("SiteProxy :: storeSceneVisit(): sending",payload["island"],payload["scene"],payload["x"],payload["y"],payload["direction"]);
         if(null == callback)
         {
            callback = onSceneVisitStored;
         }
         return sendToGateway("logSceneVisit",payload,callback);
      }
      
      private function onSceneVisitStored(response:PopResponse) : void
      {
         tracePopResponse(response,"SiteProxy::onSceneVisitStored()");
      }
      
      public function loadAS2Section(section:String, ... args) : void
      {
         var i:int = 0;
         var tribeData:TribeData = null;
         var tribeNameNoSpace:String = null;
         var prevSceneName:String = null;
         var spatial:Spatial = null;
         var transitToken:SharedObject = getLSO("TransitToken");
         refillLSO(transitToken,_outboundToken);
         shellApi.logWWW("loadAS2Section(): args length",args.length,"items after",section);
         if(args.length > 0)
         {
            for(i = 0; i < args.length; )
            {
               if(args[i] == "TribalCommon")
               {
                  tribeData = TribeUtils.getTribeOfPlayer(shellApi);
                  if(!tribeData)
                  {
                     trace(this," :: Error :: loadAS2Section : Attempting to load tribal room, player tribe not found.");
                     tribeData = TribeUtils.getTribeDataByIndex(0);
                  }
                  tribeNameNoSpace = StringUtil.removeWhiteSpace(tribeData.name);
                  args[i - 1] = args[i] + tribeNameNoSpace;
                  args[i] = tribeNameNoSpace;
                  trace(this," :: loadAS2Section : the tribal common room is",args[i - 1],args[i]);
               }
               i++;
            }
            if(args[0] == "Custom".toLocaleLowerCase())
            {
               args[0] = transitToken.data.nextIsland;
            }
            args.unshift(section);
            shellApi.logWWW("generating popURL from allArgs",args,"with",args.length,"path items");
            transitToken.data.popURL = shellApi.generateInternalLink.apply(shellApi,args);
         }
         var sceneManager:SceneManager = shellApi.sceneManager;
         if(sceneManager.currentScene is sceneManager.gameData.mapClass)
         {
            prevSceneName = sceneManager.previousScene;
            if("Home" == prevSceneName)
            {
               prevSceneName = "game.scenes.hub.town.Town";
            }
         }
         else
         {
            prevSceneName = ProxyUtils.convertSceneToStorageFormat(sceneManager.currentScene);
         }
         var pathParts:Array = ProxyUtils.getIslandAndScene(prevSceneName);
         var nextIsland:String = "totally bogus";
         if(pathParts[0])
         {
            nextIsland = ProxyUtils.convertIslandToAS2Format(pathParts[0]);
         }
         transitToken.data.prevScene = prevSceneName;
         transitToken.data.nextIsland = nextIsland;
         transitToken.data.nextScene = "GlobalAS3Embassy";
         if(shellApi.player != null)
         {
            spatial = shellApi.player.get(Spatial);
            if(spatial != null)
            {
               transitToken.data.prevX = spatial.x;
               transitToken.data.prevY = spatial.y;
               transitToken.data.prevDirection = spatial.scaleX > 0 ? "left" : "right";
            }
         }
         else
         {
            transitToken.data.prevX = sceneManager.previousSceneX;
            transitToken.data.prevY = sceneManager.previousSceneY;
            transitToken.data.prevDirection = sceneManager.previousSceneDirection;
         }
         transitToken.flush();
         if(section == "popup")
         {
            section = "gameplay";
         }
         updateR2GLocation();
         var postVars:URLVariables = new URLVariables();
         postVars.startup_path = section;
         postVars.room = "GlobalAS3Embassy";
         postVars.island = nextIsland;
         POSTToBase("GlobalAS3Embassy",nextIsland,section);
      }
      
      private function updateR2GLocation() : void
      {
         if(activeProfile.isGuest)
         {
            return;
         }
         if(!activeProfile.previousIsland)
         {
            return;
         }
         var char:SharedObject = ProxyUtils.as2lso;
         var locIsAS2:Boolean = activeProfile.previousIsland.indexOf("pop://") == 0;
         var loc:String = locIsAS2 ? activeProfile.previousIsland : (activeProfile.lastScene[activeProfile.previousIsland] as PlayerLocation).scene;
         char.data.r2g = loc;
         char.flush();
      }
      
      private function POSTToBase(scene:String, island:String, path:String = "gameplay") : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call("POSTToBase",scene,island,path);
         }
      }
      
      protected function storeSettingsPanelPrefs(musicVolume:Number, sfxVolume:Number, dialogSpeed:Number, qualityLevel:Number, preferredLanguage:String, callback:Function = null) : int
      {
         var fields:Array = [];
         fields["musicVolume"] = musicVolume;
         fields["effectsVolume"] = sfxVolume;
         fields["dialogSpeed"] = dialogSpeed;
         fields["qualityLevel"] = qualityLevel;
         fields["language"] = preferredLanguage;
         if(null == callback)
         {
            callback = onSettingsPanelStored;
         }
         return setUserFieldsOnServer(fields,callback);
      }
      
      private function onSettingsPanelStored(response:PopResponse) : void
      {
         tracePopResponse(response,"onSettingsPanelStored():");
      }
      
      protected function getUserField(fieldId:String, islandID:String = "", callback:Function = null) : int
      {
         trace(this,":: getUserField : looking for field: " + fieldId + " in island: " + islandID);
         if(!this.activeProfile.isGuest)
         {
            trace(this,":: getUserField : checking server.");
            return sendToGateway("getPlayerFields",[fieldId],Command.create(onUserFieldLoaded,fieldId,islandID,callback));
         }
         if(callback != null)
         {
            callback(null);
         }
         return -1;
      }
      
      protected function onUserFieldLoaded(result:PopResponse, fieldId:String, islandID:String = "", callback:Function = null) : void
      {
         var fields:Object = null;
         trace(this,":: onUserFieldLoaded : fieldId: " + fieldId + " in island: " + islandID + " result: " + result.toString());
         var value:Object = null;
         if(result.succeeded)
         {
            if(result.data != null)
            {
               fields = result.data.fields;
               if(fields != null && fields[fieldId] != null)
               {
                  value = JSON.parse(fields[fieldId] as String);
                  shellApi.setUserField(fieldId,value,islandID);
                  trace(this,":: onUserFieldLoaded : field value found: " + value);
               }
               else
               {
                  trace(this,":: onUserFieldLoaded : field " + fieldId + " not found in database.");
               }
            }
            else
            {
               trace(this,":: onUserFieldLoaded : results have no data for result: " + result.toString());
            }
         }
         else
         {
            trace(this,":: onUserFieldLoaded : Field Load fail: " + result.toString());
         }
         if(callback != null)
         {
            callback(value);
         }
      }
      
      protected function getUserFields(fieldIds:Array, islandID:String = "", callback:Function = null) : int
      {
         trace(this,":: getUserFields : looking for fields: " + fieldIds + " in island: " + islandID);
         if(!this.activeProfile.isGuest)
         {
            trace(this,":: getUserFields : checking server.");
            return sendToGateway("getPlayerFields",fieldIds,Command.create(onUserFieldsLoaded,fieldIds,islandID,callback));
         }
         if(callback != null)
         {
            callback(null);
         }
         return -1;
      }
      
      protected function onUserFieldsLoaded(result:PopResponse, fieldIds:Array, islandID:String = "", callback:Function = null) : void
      {
         var value:* = undefined;
         var fieldId:String = null;
         var fieldsObject:Object = null;
         var i:int = 0;
         trace(this,":: onUserFieldsLoaded : fieldIds: " + fieldIds + " in island: " + islandID + " result: " + result.toString());
         var fieldValues:Dictionary = new Dictionary();
         if(result.succeeded)
         {
            if(result.data != null)
            {
               fieldsObject = result.data.fields;
               if(fieldsObject != null)
               {
                  for(i = 0; i < fieldIds.length; )
                  {
                     fieldId = fieldIds[i];
                     if(fieldsObject[fieldId] != null)
                     {
                        value = JSON.parse(fieldsObject[fieldId]);
                        shellApi.setUserField(fieldId,value,islandID);
                        trace(this,":: onUserFieldsLoaded : for field: " + fieldId + " value found: " + value);
                     }
                     else
                     {
                        trace(this,":: onUserFieldsLoaded : field " + fieldId + " not found in database.");
                     }
                     i++;
                  }
               }
               else
               {
                  trace(this,":: onUserFieldsLoaded : results.data has no fields");
               }
            }
            else
            {
               trace(this,":: onUserFieldsLoaded : resulst has no data for result: " + result.toString());
            }
         }
         else
         {
            trace(this,":: onUserFieldsLoaded : Field Load fail: " + result.toString());
         }
         if(callback != null)
         {
            callback(fieldValues);
         }
      }
      
      protected function setUserField(fieldId:String, fieldValue:*, islandName:String, callback:Function = null) : int
      {
         var fields:Array = null;
         if(!activeProfile.isGuest)
         {
            fields = [];
            fields[fieldId] = JSON.stringify(fieldValue);
            return setUserFieldsOnServer(fields,callback);
         }
         if(callback != null)
         {
            callback();
         }
         return -1;
      }
      
      private function setUserFieldsOnServer(fieldValues:Array, callback:Function = null) : int
      {
         return sendToGateway("setPlayerFields",fieldValues,callback);
      }
      
      protected function completedIsland(island:String, callback:Function = null) : int
      {
         var charLSO:SharedObject = null;
         if(activeProfile.isGuest)
         {
            charLSO = ProxyUtils.getAS2LSO("Char");
            if(charLSO.data)
            {
               if(!charLSO.data.hasOwnProperty("islandTimes"))
               {
                  charLSO.data.islandTimes = {};
               }
               if(!charLSO.data.islandTimes[island])
               {
                  charLSO.data.islandTimes[island] = {};
               }
               charLSO.data.islandTimes[island].end = Math.round(new Date().time / 1000);
               charLSO.flush();
            }
            return -1;
         }
         shellApi.track("IslandFinished",shellApi.island,null,"IslandEvent");
         return logIslandMilestone(island,"completedIslands",callback);
      }
      
      protected function completeEvent(events:*, island:String, callback:Function = null) : int
      {
         var i:int = 0;
         var allEvents:Array = [];
         if(typeof events == "string")
         {
            allEvents.push(events);
         }
         else
         {
            if(!(events is Array))
            {
               throw new Error("Can\'t process " + events + " because it is neither String nor Array");
            }
            allEvents = events.slice();
         }
         var eventsToSave:Array = extractPermanentEvents(allEvents);
         var numEventsToSave:int = int(eventsToSave.length);
         for(i = 0; i < numEventsToSave; )
         {
            eventsToSave[i] = ProxyUtils.convertEventToServerFormat(eventsToSave[i],island);
            i++;
         }
         if(0 < numEventsToSave)
         {
            if(activeProfile.isGuest)
            {
               syncEventsToAS2LSO(island);
            }
            return sendToGateway("completeEvent",eventsToSave,callback);
         }
         return -1;
      }
      
      protected function deleteEvent(events:*, island:String, callback:Function = null) : int
      {
         var i:int = 0;
         var allEvents:Array = [];
         if(typeof events == "string")
         {
            allEvents.push(events);
         }
         else
         {
            if(!(events is Array))
            {
               throw new Error("Can\'t process " + events + " because it is neither String nor Array");
            }
            allEvents = events.slice();
         }
         var eventsToDelete:Array = extractPermanentEvents(allEvents);
         var deleteCount:int = int(eventsToDelete.length);
         for(i = 0; i < deleteCount; )
         {
            eventsToDelete[i] = ProxyUtils.convertEventToServerFormat(eventsToDelete[i],island);
            i++;
         }
         if(0 < deleteCount)
         {
            trace(this," :: deleteEvent : " + eventsToDelete);
            if(activeProfile.isGuest)
            {
               syncEventsToAS2LSO(island);
            }
            return sendToGateway("deleteEvent",eventsToDelete,callback);
         }
         return -1;
      }
      
      protected function getItem(item:String, type:String = null, callback:Function = null) : int
      {
         if(type == null)
         {
            type = shellApi.island;
         }
         var itemFormattedForServer:Number = ProxyUtils.convertItemToServerFormat(item,type,ProxyUtils.itemToIdMap[type]);
         if(!isNaN(itemFormattedForServer))
         {
            if(DataUtils.validString(type))
            {
               syncItemsToAS2LSO(type);
            }
            else
            {
               trace(this,":: getItem : invalid item type: " + type);
            }
            shellApi.logWWW(this,":::: getting item : " + itemFormattedForServer);
            return sendToGateway("getItem",itemFormattedForServer,callback);
         }
         return -1;
      }
      
      protected function removeItem(item:String, type:String = null, callback:Function = null) : int
      {
         if(type == null)
         {
            type = shellApi.island;
         }
         var itemFormattedForServer:Number = ProxyUtils.convertItemToServerFormat(item,type,ProxyUtils.itemToIdMap[type]);
         if(!isNaN(itemFormattedForServer))
         {
            syncItemsToAS2LSO(type);
            shellApi.logWWW("SiteProxy :: removing item : " + itemFormattedForServer);
            return sendToGateway("removeItem",itemFormattedForServer,callback);
         }
         return -1;
      }
      
      public function syncItemsToAS2LSO(type:String) : void
      {
         var event:String = null;
         var item:String = null;
         var lso:SharedObject = ProxyUtils.as2lso;
         var allCurrentItems:Vector.<String> = CardSet(shellApi.itemManager.getMakeSet(type)).cardIds;
         var allEvents:Vector.<String> = shellApi.gameEventManager.getEvents(type);
         var convertedRemovedItems:Array = [];
         var convertedCurrentItems:Array = [];
         var index:int = 0;
         var islandAS2:String = ProxyUtils.convertIslandToAS2Format(type);
         for(index = 0; index < allEvents.length; )
         {
            event = allEvents[index];
            if(event.indexOf("gotItem_") > -1)
            {
               item = event.slice("gotItem_".length);
               if(allEvents.indexOf("hasItem_" + item) < 0)
               {
                  convertedRemovedItems.push(ProxyUtils.convertItemToServerFormat(item,type,ProxyUtils.itemToIdMap[type]));
               }
            }
            index++;
         }
         if(!lso.data.hasOwnProperty("removedItems"))
         {
            lso.data.removedItems = {};
         }
         lso.data.removedItems[islandAS2] = convertedRemovedItems;
         for(index = 0; index < allCurrentItems.length; )
         {
            convertedCurrentItems.push(ProxyUtils.convertItemToServerFormat(allCurrentItems[index],type,ProxyUtils.itemToIdMap[type]));
            index++;
         }
         if(!lso.data.hasOwnProperty("inventory"))
         {
            lso.data.inventory = {};
         }
         lso.data.inventory[islandAS2] = convertedCurrentItems;
         lso.flush();
      }
      
      private function logIslandMilestone(island:String, methodName:String, callback:Function = null) : int
      {
         var payload:Object = {};
         island = ProxyUtils.convertIslandToServerFormat(island);
         payload[island] = Math.round(new Date().time / 1000);
         trace("SiteProxy ::",methodName,":",island);
         return sendToGateway(methodName,payload,callback);
      }
      
      private function onPOSTResult(event:Event) : void
      {
         var theResult:String = (event.target as URLLoader).data;
         var resultVars:URLVariables = new URLVariables((event.target as URLLoader).data);
         shellApi.logWWW("POST result",theResult,JSON.stringify(resultVars));
         for(var p:String in resultVars)
         {
            shellApi.logWWW(p,"=",resultVars[p]);
         }
         (event.target as URLLoader).removeEventListener("complete",onPOSTResult);
         (event.target as URLLoader).removeEventListener("ioError",onPOSTError);
      }
      
      private function onPOSTError(e:IOErrorEvent) : void
      {
         shellApi.logWWW("POST error:",e.text);
         (e.target as URLLoader).removeEventListener("complete",onPOSTResult);
         (e.target as URLLoader).removeEventListener("ioError",onPOSTError);
      }
      
      private function encodeUserName(s:String) : String
      {
         var randomness:String;
         var generate:* = function(n:Number):String
         {
            var i:int = 0;
            var b64Alpha:Array = new Array("A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z","a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z","0","1","2","3","4","5","6","7","8","9");
            var alphaLen:int = int(b64Alpha.length);
            var r:String = "";
            for(i = 0; i < n; )
            {
               r += b64Alpha[Math.floor(Math.random() * alphaLen)];
               i++;
            }
            return r;
         };
         if(!s)
         {
            return null;
         }
         randomness = generate(6);
         return Base64.encode(randomness + Base64.encode(s));
      }
      
      private function sceneIsStorable(sceneName:String) : Boolean
      {
         var unstorableScenes:Vector.<String> = new <String>["game.scenes.mocktropica.megaFightingBots::MegaFightingBots"];
         var sceneIndex:int = unstorableScenes.indexOf(sceneName);
         trace(this," :: sceneIsStorable : the scene",sceneName,-1 == sceneIndex ? "is" : "is not","storable");
         return -1 == sceneIndex;
      }
      
      private function respondWithRegrets(regret:String, callback:Function) : void
      {
         var response:PopResponse = new PopResponse(22);
         response.error = regret;
         callback(response);
      }
      
      private function syncEventsToAS2LSO(island:String) : void
      {
         var n:int = 0;
         var lso:SharedObject = ProxyUtils.as2lso;
         var allEvents:Vector.<String> = shellApi.gameEventManager.getEvents(island);
         var eventsToSave:Array = [];
         var islandAS2:String = ProxyUtils.convertIslandToAS2Format(island);
         for(n = 0; n < allEvents.length; )
         {
            if(ProxyUtils.permanentEvents != null)
            {
               if(ProxyUtils.permanentEvents.indexOf(allEvents[n]) > -1)
               {
                  eventsToSave.push(ProxyUtils.convertEventToServerFormat(allEvents[n],island));
               }
            }
            else
            {
               eventsToSave.push(ProxyUtils.convertEventToServerFormat(allEvents[n],island));
            }
            n++;
         }
         if(!lso.data.hasOwnProperty("completedEvents"))
         {
            lso.data.completedEvents = {};
         }
         lso.data.completedEvents[islandAS2] = eventsToSave;
         lso.flush();
      }
      
      private function extractPermanentEvents(events:Array, canExtractAll:Boolean = false) : Array
      {
         var i:int = 0;
         var shouldSaveEvent:Boolean = false;
         var eventsToSave:Array = [];
         var listLength:int = int(events.length);
         for(i = 0; i < listLength; )
         {
            shouldSaveEvent = "started" == events[i];
            if(ProxyUtils.permanentEvents)
            {
               if(ProxyUtils.permanentEvents.indexOf(events[i]) > -1)
               {
                  shouldSaveEvent = true;
               }
            }
            else if(canExtractAll)
            {
               shouldSaveEvent = true;
            }
            if(shouldSaveEvent)
            {
               eventsToSave.push(events[i]);
            }
            else
            {
               trace(this," :: completeEvent " + events[i] + " is a temp event and will not be saved to the server.");
            }
            i++;
         }
         return eventsToSave;
      }
      
      public function setupLogoutTimeout() : void
      {
         var wallClock:WallClock = new WallClock();
         wallClock.chime.add(onClockChime);
      }
      
      private function onClockChime() : void
      {
         shellApi.logWWW("ten minutes has elapsed, let\'s check the server status, shall we?");
         getServerStatus(onServerStatus);
      }
      
      private function onServerStatus(response:PopResponse) : void
      {
         var message:String = null;
         var sceneGroup:SceneUIGroup = null;
         trace("server status:",response.toString());
         if(response.data)
         {
            if(response.data.answer)
            {
               trace("server status is",response.data.answer);
               if("ok" != response.data.answer)
               {
                  message = DataUtils.useString(response.data.message,"Please logout now");
                  sceneGroup = shellApi.groupManager.getGroupById("ui") as SceneUIGroup;
                  sceneGroup.showMessage(message,this.navigateToPopHome);
               }
            }
         }
      }
      
      public function navigateToPopHome() : void
      {
         navigateToURL(new URLRequest("/"),"_self");
      }
      
      private function checkTransitToken() : void
      {
         var lso:SharedObject = readLSO("TransitToken");
         if(lso.data)
         {
            _inboundToken = lso.data;
            _outboundToken = returnTokenDataFromTransitTokenData(_inboundToken);
         }
         lso = getLSO("Char");
         if(lso.data)
         {
            lso.data.enteringNewIsland = false;
            lso.flush();
         }
      }
      
      private function returnTokenDataFromTransitTokenData(inboundTokenData:Object) : Object
      {
         shellApi.logWWW("extracting return token data from inbound token data:",JSON.stringify(inboundTokenData));
         var returnTokenData:Object = {};
         returnTokenData.prevSection = inboundTokenData.nextSection;
         returnTokenData.nextSection = inboundTokenData.prevSection;
         returnTokenData.prevIsland = inboundTokenData.nextIsland;
         returnTokenData.nextIsland = inboundTokenData.prevIsland;
         returnTokenData.prevScene = inboundTokenData.nextScene;
         returnTokenData.nextScene = inboundTokenData.prevScene;
         returnTokenData.prevX = inboundTokenData.nextX;
         returnTokenData.nextX = inboundTokenData.prevX;
         returnTokenData.prevY = inboundTokenData.nextY;
         returnTokenData.nextY = inboundTokenData.prevY;
         returnTokenData.prevDirection = inboundTokenData.nextDirection;
         returnTokenData.nextDirection = inboundTokenData.prevDirection;
         return returnTokenData;
      }
      
      private function syncPhotoToAS2LSO(photoID:String) : void
      {
         var lso:SharedObject = ProxyUtils.as2lso;
         var existingPhotos:Array = [];
         if(lso.data.photos)
         {
            existingPhotos = lso.data.photos.split(",");
         }
         if(-1 == existingPhotos.indexOf(photoID))
         {
            existingPhotos.push(photoID);
            lso.data.photos = existingPhotos.join(",");
            lso.flush();
         }
      }
   }
}

