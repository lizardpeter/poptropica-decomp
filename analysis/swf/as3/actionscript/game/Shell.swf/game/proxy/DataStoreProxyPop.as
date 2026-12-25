package game.proxy
{
   import engine.util.Command;
   import flash.net.URLVariables;
   import game.data.character.LookConverter;
   import game.data.character.part.PartKeyLibrary;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.managers.ProfileManager;
   import game.util.DataUtils;
   import game.util.ProxyUtils;
   
   public class DataStoreProxyPop extends DataStoreProxy
   {
      
      private var _partKeyLibrary:PartKeyLibrary;
      
      protected var _lookConverter:LookConverter;
      
      public function DataStoreProxyPop()
      {
         super();
         _lookConverter = new LookConverter();
      }
      
      public function get partKeyLibrary() : PartKeyLibrary
      {
         return _partKeyLibrary;
      }
      
      public function set partKeyLibrary(newKeys:PartKeyLibrary) : void
      {
         _partKeyLibrary = newKeys;
      }
      
      override public function call(transactionData:DataStoreRequest, callback:Function = null) : int
      {
         var args:Object = null;
         var waitTime:uint = uint(transactionData.hasOwnProperty("requestTimeoutMillis") ? transactionData.requestTimeoutMillis : 0);
         if(1 == transactionData.requestType)
         {
            var _loc5_:uint = transactionData.dataDescriptor;
            args = extractStorageArgs(transactionData);
            if(!args.methodArg)
            {
               return super.call(transactionData,callback);
            }
         }
         else if(2 == transactionData.requestType)
         {
            switch(transactionData.dataDescriptor)
            {
               case 666:
                  login(transactionData.requestData.login,transactionData.requestData.pass_hash,callback);
                  return 0;
               case 35:
                  retrieveItemInfo(transactionData.requestData.item_ids,callback);
                  return 0;
               case 37:
                  retrieveIslandCompletions(callback);
                  return 0;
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
            trace("DataStoreProxyPop::call() Unknown requestType",transactionData.requestType);
         }
         return args && args.methodArg ? sendToGatewayWithTimeout(args.methodArg,args.payloadArg,callback,waitTime) : -1;
      }
      
      override protected function extractStorageArgs(transactionData:DataStoreRequest) : Object
      {
         var data:URLVariables = transactionData.requestData;
         var args:Object = {
            "methodArg":null,
            "payloadArg":null
         };
         var payload:Array = [];
         switch(transactionData.dataDescriptor)
         {
            case 105:
               args.methodArg = "createRealm";
               payload["realm_name"] = data.realmName;
               payload["biome_name"] = data.biomeName;
               payload["size"] = data.realmSize;
               payload["realm_seed"] = data.realmSeed;
               args.payloadArg = payload;
               break;
            case 107:
               args.methodArg = "saveRealm";
               payload["realm_id"] = data.realmID;
               payload["realm_name"] = data.realmName;
               payload["biome_name"] = data.biomeName;
               payload["size"] = data.realmSize;
               args.payloadArg = payload;
               break;
            case 110:
               args.methodArg = "deleteRealm";
               payload["realm_id"] = data.realmID;
               args.payloadArg = payload;
               break;
            case 108:
               args.methodArg = "saveRealmScene";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["biome_name"] = data.biomeName;
               payload["file_data"] = data.filePath;
               payload["thumbnail_data"] = data.thumbnailData;
               payload["scene_shared"] = data.sharedStatus;
               if(!isNaN(data.xPos))
               {
                  payload["x_position"] = data.xPos;
               }
               if(!isNaN(data.yPos))
               {
                  payload["y_position"] = data.yPos;
               }
               args.payloadArg = payload;
               break;
            case 113:
               args.methodArg = "saveItemCount";
               payload["item_id"] = data.itemID;
               payload["item_count"] = data.itemCount;
               args.payloadArg = payload;
               break;
            case 114:
               args.methodArg = "incrementItemCount";
               payload["item_id"] = data.itemID;
               payload["increment_by"] = data.amount;
               args.payloadArg = payload;
               break;
            case 117:
               args.methodArg = "saveUserStats";
               payload["poptanium"] = data.poptaniumCount;
               args.payloadArg = payload;
               break;
            case 118:
               args.methodArg = "saveUserStats";
               payload["experience"] = data.experienceCount;
               args.payloadArg = payload;
               break;
            case 119:
               args.methodArg = "saveUserStats";
               payload["poptanium"] = data.poptaniumDelta;
               payload["experience"] = data.experienceDelta;
               args.payloadArg = payload;
               break;
            case 115:
               args.methodArg = "saveUserLandItem";
               payload["item_name"] = data.itemName;
               payload["item_count"] = data.itemCount;
               args.payloadArg = payload;
               break;
            case 120:
               args.methodArg = "visitRealm";
               payload["realm_id"] = data.realmID;
               args.payloadArg = payload;
               break;
            case 121:
               args.methodArg = "visitRealmScene";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["x_position"] = data.xPos;
               payload["y_position"] = data.yPos;
               args.payloadArg = payload;
               break;
            case 122:
               args.methodArg = "saveRealmLocation";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["x_position"] = data.xPos;
               payload["y_position"] = data.yPos;
               args.payloadArg = payload;
               break;
            case 123:
               args.methodArg = "setRealmShareStatus";
               payload["realm_id"] = data.realmID;
               payload["status"] = data.shareStatus;
               args.payloadArg = payload;
               break;
            case 124:
               args.methodArg = "setSceneShareStatus";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["status"] = data.shareStatus;
               args.payloadArg = payload;
               break;
            case 125:
               args.methodArg = "setRealmApprovalStatus";
               payload["realm_id"] = data.realmID;
               payload["status"] = data.approvalStatus;
               args.payloadArg = payload;
               break;
            case 126:
               args.methodArg = "setSceneApprovalStatus";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["status"] = data.approvalStatus;
               args.payloadArg = payload;
               break;
            case 127:
               args.methodArg = "rateRealm";
               payload["realm_id"] = data.realmID;
               payload["rating"] = data.rating;
               args.payloadArg = payload;
               break;
            case 128:
               args.methodArg = "rateScene";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["rating"] = data.rating;
               args.payloadArg = payload;
               break;
            default:
               trace("DataStoreProxyPop::extractStorageArgs() kicking",JSON.stringify(transactionData),"to super");
               return super.extractStorageArgs(transactionData);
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
            case 102:
               args.methodArg = "getCampaigns";
               args.payloadArg = data.playerContext;
               break;
            case 103:
               args.methodArg = "getActiveCampaigns";
               args.payloadArg = data.types;
               break;
            case 106:
               args.methodArg = "getRealms";
               payload["login"] = data.creator;
               args.payloadArg = payload;
               break;
            case 107:
               args.methodArg = "getRealm";
               payload["realm_id"] = data.realmID;
               args.payloadArg = payload;
               break;
            case 108:
               args.methodArg = "getRealmScene";
               payload["realm_id"] = data.realmID;
               payload["scene_id"] = data.sceneID;
               payload["bucket"] = data.bucket;
               args.payloadArg = payload;
               break;
            case 109:
               args.methodArg = "getRealmSceneMap";
               payload["realm_id"] = data.realmID;
               args.payloadArg = payload;
               break;
            case 111:
               args.methodArg = "getRealmsLastScene";
               break;
            case 112:
               args.methodArg = "getRealmLastSceneByRealmId";
               payload["realm_id"] = data.realmID;
               args.payloadArg = payload;
               break;
            case 113:
               args.methodArg = "getItemCount";
               payload["item_id"] = data.itemID;
               args.payloadArg = payload;
               break;
            case 115:
               args.methodArg = "getUserLandItems";
               break;
            case 116:
               args.methodArg = "getUserLandItemsByType";
               payload["item_name"] = data.itemName;
               args.payloadArg = payload;
               break;
            case 119:
               args.methodArg = "getUserStats";
               break;
            case 129:
               args.methodArg = "getPublicRealms";
               payload["quantity"] = data.quantity;
               payload["offset"] = data.offset;
               args.payloadArg = payload;
               break;
            case 130:
               args.methodArg = "getPendingRealms";
               payload["quantity"] = data.quantity;
               payload["offset"] = data.offset;
               args.payloadArg = payload;
               break;
            case 135:
               args.methodArg = "getPendingRealmScenes";
               payload["realm_id"] = data.realmID;
               payload["first_scene_id"] = data.firstSceneID;
               payload["last_scene_id"] = data.lastSceneID;
               args.payloadArg = payload;
               break;
            case 131:
               args.methodArg = "getUserInfo";
               payload["lookup_user"] = data.lookupUser;
               args.payloadArg = payload;
               break;
            case 36:
               args.methodArg = "getLastScenes";
               break;
            case 777:
               args.methodArg = "getRandomWinner";
               args.payloadArg = data.prizes;
               break;
            default:
               trace("DataStoreProxyPop::extractRetrievalArgs() kicking",JSON.stringify(transactionData),"to super");
               return super.extractRetrievalArgs(transactionData);
         }
         return args;
      }
      
      protected function login(login:String, pass_hash:String, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         var path:String = null;
         var response:PopResponse = null;
         if(null == callback)
         {
            callback = onLogin;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables();
            postVars.login = login;
            postVars.pass_hash = pass_hash;
            path = "https://www.poptropica.com" + super.commData.loginURL;
            gatewayManager.makeConnection(path,postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            callback(response);
         }
      }
      
      public function onLogin(response:PopResponse) : void
      {
         var lookString:String = null;
         var firstName:String = null;
         var lastName:String = null;
         var data:Object = null;
         var summary:String = "Error retrieving login";
         if(response.succeeded)
         {
            if(response.data)
            {
               if(response.data.error || !response.data.hasOwnProperty("json"))
               {
                  summary = "Error from server: " + response.data.error;
               }
               else
               {
                  data = JSON.parse(response.data.json);
                  lookString = data.look;
                  firstName = data.firstname;
                  lastName = data.lastname;
                  activeProfile.avatarFirstName = DataUtils.useString(firstName,activeProfile.avatarFirstName);
                  activeProfile.avatarLastName = DataUtils.useString(lastName,activeProfile.avatarLastName);
                  if(lookString != null)
                  {
                     activeProfile.look = _lookConverter.playerLookFromLookString(shellApi,lookString,null,partKeyLibrary,activeProfile);
                  }
                  summary = "Success retrieving login:" + response.data.toString();
               }
            }
         }
         else
         {
            summary += ": " + response.error;
         }
         trace(this," ::onLogin : summary: " + summary);
      }
      
      private function retrieveItemInfo(IDs:Array, callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         var response:PopResponse = null;
         if(null == callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables();
            postVars["item_ids[]"] = IDs;
            gatewayManager.makeConnection(secureHost + "/interface/call.php?class=PopItem&method=getInfo",postVars,callback);
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            callback(response);
         }
      }
      
      private function retrieveIslandCompletions(callback:Function = null) : void
      {
         var postVars:URLVariables = null;
         var response:PopResponse = null;
         if(null == callback)
         {
            callback = tracePopResponse;
         }
         if(gatewayManager)
         {
            postVars = new URLVariables("sorting_type=accomplishment");
            gatewayManager.makeAuthorizedConnection(secureHost + commData.getCompletionsURL,postVars,Command.create(onIslandCompletions,callback));
         }
         else
         {
            response = new PopResponse(22);
            response.error = "gateway manager is null";
            callback(response);
         }
      }
      
      private function onIslandCompletions(response:PopResponse, callback:Function) : void
      {
         var completions:Object = null;
         var profileManager:ProfileManager = null;
         var profile:ProfileData = null;
         if(response.succeeded)
         {
            completions = JSON.parse(response.data.islands_json);
         }
         if(completions)
         {
            completions = combineCompletions(completions);
            profileManager = shellApi.profileManager;
            profile = profileManager.active;
            for(var p:String in completions)
            {
               profile.islandCompletes[p] = completions[p];
            }
            profileManager.save();
         }
         callback(response);
      }
      
      private function combineCompletions(completions:Object) : Object
      {
         var AS2IslandName:String = null;
         var AS3IslandName:String = null;
         var combined:Object = {};
         for(var p:String in completions)
         {
            AS2IslandName = p;
            if(AS2IslandName.substr(-4) == "_as3")
            {
               AS2IslandName = AS2IslandName.slice(0,-4);
            }
            AS3IslandName = ProxyUtils.AS3IslandNameFromAS2IslandName(AS2IslandName);
            if(combined.hasOwnProperty(AS3IslandName))
            {
               var _loc6_:String = AS3IslandName;
               var _loc7_:Number = combined[_loc6_] + completions[p];
               combined[_loc6_] = _loc7_;
            }
            else
            {
               combined[AS3IslandName] = completions[p];
            }
         }
         return combined;
      }
   }
}

