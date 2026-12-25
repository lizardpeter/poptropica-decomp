package game.proxy
{
   import com.novafusion.net.amfphp.AmfphpGateway;
   import com.novafusion.net.amfphp.Call;
   import com.novafusion.net.amfphp.CallEvent;
   import game.data.ads.PlayerContext;
   import game.data.comm.BrainTrackingData;
   import game.data.comm.PopResponse;
   import game.managers.GatewayManager;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class PopGateway
   {
      
      public static const FETCH_COMMAND:String = "fetch";
      
      public static const SAVE_COMMAND:String = "save";
      
      public static const OPEN_SERVICE_NAME:String = "OpenService";
      
      public static const GET_CAMPAIGNS_COMMAND:String = "getCampaigns";
      
      public static const GET_ACTIVE_CAMPAIGNS_COMMAND:String = "getActiveCampaigns";
      
      public static const GET_WEB_PREFIX_COMMAND:String = "getWebPrefix";
      
      public static const STATUS_COMMAND:String = "status";
      
      public static const GET_FEATURE_STATUS_COMMAND:String = "getFeatureStatus";
      
      public static const PLAYER_SERVICE_NAME:String = "PlayerService";
      
      public static const GET_PLAYER_FIELDS:String = "getPlayerFields";
      
      public static const SET_PLAYER_FIELDS:String = "setPlayerFields";
      
      public static const GET_ISLAND_INFO:String = "getIslandInfo";
      
      public static const GET_LAST_SCENE:String = "getLastScene";
      
      public static const GET_LAST_SCENES:String = "getLastScenes";
      
      public static const LOG_SCENE_VISIT:String = "logSceneVisit";
      
      public static const ADD_ITEM_TO_INVENTORY:String = "addItemToInventory";
      
      public static const REMOVE_ITEM_FROM_INVENTORY:String = "removeItemFromInventory";
      
      public static const COMPLETE_EVENT:String = "completeEvent";
      
      public static const COMPLETED_ISLANDS:String = "completedIslands";
      
      public static const DELETE_EVENTS:String = "deleteEvents";
      
      public static const RESET_ISLAND:String = "resetIsland";
      
      public static const STARTED_ISLANDS:String = "startedIslands";
      
      public static const CREATE_REALM:String = "createRealm";
      
      public static const GET_REALMS:String = "getRealms";
      
      public static const GET_REALM:String = "getRealm";
      
      public static const GET_REALM_SCENE:String = "getRealmScene";
      
      public static const GET_REALM_SCENE_MAP:String = "getRealmSceneMap";
      
      public static const SAVE_REALM:String = "saveRealm";
      
      public static const SAVE_REALM_SCENE:String = "saveRealmScene";
      
      public static const DELETE_REALM:String = "deleteRealm";
      
      public static const GET_REALMS_LAST_SCENE:String = "getRealmsLastScene";
      
      public static const GET_REALM_LAST_SCENE_BY_REALM_ID:String = "getRealmLastSceneByRealmId";
      
      public static const GET_ITEM_COUNT:String = "getItemCount";
      
      public static const SAVE_ITEM_COUNT:String = "saveItemCount";
      
      public static const INCREMENT_ITEM_COUNT:String = "incrementItemCount";
      
      public static const GET_USER_LAND_ITEMS:String = "getUserLandItems";
      
      public static const GET_USER_LAND_ITEMS_BY_TYPE:String = "getUserLandItemsByType";
      
      public static const SAVE_USER_LAND_ITEM:String = "saveUserLandItem";
      
      public static const GET_USER_STATS:String = "getUserStats";
      
      public static const SAVE_USER_STATS:String = "saveUserStats";
      
      public static const VISIT_REALM:String = "visitRealm";
      
      public static const VISIT_REALM_SCENE:String = "visitRealmScene";
      
      public static const SAVE_REALM_LOCATION:String = "saveRealmLocation";
      
      public static const SET_REALM_SHARE_STATUS:String = "setRealmShareStatus";
      
      public static const SET_SCENE_SHARE_STATUS:String = "setSceneShareStatus";
      
      public static const SET_REALM_APPROVAL_STATUS:String = "setRealmApprovalStatus";
      
      public static const SET_SCENE_APPROVAL_STATUS:String = "setSceneApprovalStatus";
      
      public static const RATE_REALM:String = "rateRealm";
      
      public static const RATE_SCENE:String = "rateScene";
      
      public static const GET_PUBLIC_REALMS:String = "getPublicRealms";
      
      public static const GET_PENDING_REALMS:String = "getPendingRealms";
      
      public static const GET_USER_INFO:String = "getUserInfo";
      
      public static const GET_PENDING_REALM_SCENES:String = "getPendingRealmScenes";
      
      private static const COMPLETED_EVENTS:String = "completedEvents";
      
      private static const GET_FIELDS:String = "getFields";
      
      private static const SET_FIELDS:String = "setFields";
      
      private static const GET_SCENE:String = "getScene";
      
      private static const VISITED_SCENE:String = "visitedScene";
      
      public static const NO_AUTH_DATA:String = "noAuthData";
      
      public static const BRAIN_SERVICE_NAME:String = "BrainService";
      
      public static const TRACK_COMMAND:String = "track";
      
      public static const GET_RANDOM_WINNER:String = "getRandomWinner";
      
      public var responsePending:Signal;
      
      private var gateway:AmfphpGateway;
      
      private var authorizationData:Object;
      
      private var gatewayManager:GatewayManager;
      
      public function PopGateway(param1:GatewayManager, param2:Function = null)
      {
         super();
         gatewayManager = param1;
         gateway = new AmfphpGateway("");
         if(Boolean(param2))
         {
            gateway.addEventListener("netStatus",param2);
            gateway.addEventListener("ioError",param2);
            gateway.addEventListener("securityError",param2);
         }
         gateway.setListeners(onAMFPHPResult,onAMFPHPError);
         responsePending = new Signal(uint,PopResponse);
      }
      
      public static function methodRequiresCredentials(param1:String) : Boolean
      {
         var _loc2_:String = PopGateway.serviceForMethod(param1);
         return "PlayerService" == _loc2_;
      }
      
      private static function serviceForMethod(param1:String) : String
      {
         if(0 == param1.indexOf("track"))
         {
            return "BrainService";
         }
         var _loc2_:Array = ["getCampaigns","getActiveCampaigns","getWebPrefix","getServerStatus","getPendingRealms"];
         var _loc3_:Boolean = -1 < _loc2_.indexOf(param1);
         trace("PopGateway::serviceForMethod(): isOpen?",_loc3_,"returning",_loc3_ ? "OpenService" : "PlayerService");
         return _loc3_ ? "OpenService" : "PlayerService";
      }
      
      public function get authData() : Object
      {
         return authorizationData;
      }
      
      public function set authData(param1:Object) : void
      {
         authorizationData = Utils.overlayObjectProperties(param1,{
            "login":"",
            "pass_hash":"",
            "dbid":""
         });
      }
      
      public function set gatewayURL(param1:String) : void
      {
         gateway.gateway = param1;
      }
      
      public function get gatewayURL() : String
      {
         return gateway.gateway;
      }
      
      public function sendCall(param1:Call) : Call
      {
         gateway.talk(param1);
         return param1;
      }
      
      public function getCampaigns(param1:PlayerContext) : Call
      {
         var _loc3_:Array = [];
         _loc3_["age"] = param1.age;
         _loc3_["gender"] = param1.gender;
         _loc3_["island"] = param1.island;
         _loc3_["types"] = param1.types;
         _loc3_["exclude"] = param1.exclude;
         trace(this,":: getCampaigns: context:",param1);
         var _loc2_:Call = new Call("OpenService/getCampaigns",_loc3_);
         return sendCall(_loc2_);
      }
      
      public function getActiveCampaigns(param1:Array) : Call
      {
         var _loc3_:Object = {};
         _loc3_["types"] = param1;
         trace(this,":: getActiveCampaigns : types:" + param1);
         var _loc2_:Call = new Call("OpenService/getActiveCampaigns",_loc3_);
         return sendCall(_loc2_);
      }
      
      public function getWebPrefix(param1:Object = null) : Call
      {
         var _loc2_:Call = new Call("OpenService/getWebPrefix");
         return sendCall(_loc2_);
      }
      
      public function getServerStatus(param1:Object = null) : Call
      {
         var _loc3_:Object = gatewayManager.credentials;
         var _loc2_:Call = new Call("OpenService/status");
         if(_loc3_)
         {
            _loc2_.addParams(_loc3_);
            sendCall(_loc2_);
         }
         else
         {
            _loc2_.fault = "Didn\'t send status, no usable credentials found.";
         }
         return _loc2_;
      }
      
      public function getFeatureStatus(param1:String) : Call
      {
         var _loc3_:Array = [];
         _loc3_["feature"] = param1;
         var _loc2_:Call = new Call("OpenService/getFeatureStatus",_loc3_);
         return sendCall(_loc2_);
      }
      
      public function getLastScenes(param1:Object = null) : Call
      {
         return fetchFromPlayerService("getLastScenes",null);
      }
      
      public function getPlayerFields(param1:Array) : Call
      {
         return fetchFromPlayerService("getFields",param1);
      }
      
      public function setPlayerFields(param1:Array) : Call
      {
         return saveToPlayerService("setFields",param1);
      }
      
      public function getIslandInfo(param1:Array) : Call
      {
         return fetchFromPlayerService("getIslandInfo",param1);
      }
      
      public function logSceneVisit(param1:Array) : Call
      {
         return saveToPlayerService("visitedScene",param1);
      }
      
      public function getLastScene(param1:Object = null) : Call
      {
         return fetchFromPlayerService("getScene",null);
      }
      
      public function getUserInfo(param1:Array) : Call
      {
         return fetchFromPlayerService("getUserInfo",param1);
      }
      
      public function getItem(param1:int) : Call
      {
         return saveToPlayerService("addItemToInventory",param1);
      }
      
      public function removeItem(param1:int) : Call
      {
         return saveToPlayerService("removeItemFromInventory",param1);
      }
      
      public function startedIslands(param1:Object) : Call
      {
         return saveToPlayerService("startedIslands",param1);
      }
      
      public function completedIslands(param1:Object) : Call
      {
         return saveToPlayerService("completedIslands",param1);
      }
      
      public function completeEvent(param1:Array) : Call
      {
         return saveToPlayerService("completedEvents",param1);
      }
      
      public function deleteEvent(param1:Array) : Call
      {
         return saveToPlayerService("deleteEvents",param1);
      }
      
      public function resetIsland(param1:String) : Call
      {
         return saveToPlayerService("resetIsland",param1);
      }
      
      public function createRealm(param1:Object) : Call
      {
         return saveToPlayerService("createRealm",param1);
      }
      
      public function getRealms(param1:Object) : Call
      {
         return fetchFromPlayerService("getRealms",param1);
      }
      
      public function getRealm(param1:Object) : Call
      {
         return fetchFromPlayerService("getRealm",param1);
      }
      
      public function getRealmScene(param1:Object) : Call
      {
         return fetchFromPlayerService("getRealmScene",param1);
      }
      
      public function getRealmSceneMap(param1:Object) : Call
      {
         return fetchFromPlayerService("getRealmSceneMap",param1);
      }
      
      public function saveRealm(param1:Object) : Call
      {
         return saveToPlayerService("saveRealm",param1);
      }
      
      public function saveRealmScene(param1:Object) : Call
      {
         return saveToPlayerService("saveRealmScene",param1);
      }
      
      public function deleteRealm(param1:Object) : Call
      {
         return saveToPlayerService("deleteRealm",param1);
      }
      
      public function getRealmsLastScene(param1:Object = null) : Call
      {
         return fetchFromPlayerService("getRealmsLastScene",null);
      }
      
      public function getRealmLastSceneByRealmId(param1:Object) : Call
      {
         return fetchFromPlayerService("getRealmLastSceneByRealmId",param1);
      }
      
      public function getItemCount(param1:Object) : Call
      {
         return fetchFromPlayerService("getItemCount",param1);
      }
      
      public function saveItemCount(param1:Object) : Call
      {
         return saveToPlayerService("saveItemCount",param1);
      }
      
      public function incrementItemCount(param1:Object) : Call
      {
         return saveToPlayerService("incrementItemCount",param1);
      }
      
      public function getUserLandItems(param1:Object = null) : Call
      {
         return fetchFromPlayerService("getUserLandItems",null);
      }
      
      public function getUserLandItemsByType(param1:Object) : Call
      {
         return fetchFromPlayerService("getUserLandItemsByType",param1);
      }
      
      public function saveUserLandItem(param1:Object) : Call
      {
         return saveToPlayerService("saveUserLandItem",param1);
      }
      
      public function getUserStats(param1:Object = null) : Call
      {
         return fetchFromPlayerService("getUserStats",null);
      }
      
      public function saveUserStats(param1:Object) : Call
      {
         return saveToPlayerService("saveUserStats",param1);
      }
      
      public function visitRealm(param1:Object) : Call
      {
         return saveToPlayerService("visitRealm",param1);
      }
      
      public function visitRealmScene(param1:Object) : Call
      {
         return saveToPlayerService("visitRealmScene",param1);
      }
      
      public function saveRealmLocation(param1:Object) : Call
      {
         return saveToPlayerService("saveRealmLocation",param1);
      }
      
      public function setRealmShareStatus(param1:Object) : Call
      {
         return saveToPlayerService("setRealmShareStatus",param1);
      }
      
      public function setSceneShareStatus(param1:Object) : Call
      {
         return saveToPlayerService("setSceneShareStatus",param1);
      }
      
      public function setRealmApprovalStatus(param1:Object) : Call
      {
         return saveToPlayerService("setRealmApprovalStatus",param1);
      }
      
      public function setSceneApprovalStatus(param1:Object) : Call
      {
         return saveToPlayerService("setSceneApprovalStatus",param1);
      }
      
      public function rateRealm(param1:Object) : Call
      {
         return saveToPlayerService("rateRealm",param1);
      }
      
      public function rateScene(param1:Object) : Call
      {
         return saveToPlayerService("rateScene",param1);
      }
      
      public function getPublicRealms(param1:Object) : Call
      {
         return fetchFromPlayerService("getPublicRealms",param1);
      }
      
      public function getPendingRealms(param1:Object) : Call
      {
         return fetchFromPlayerService("getPendingRealms",param1);
      }
      
      public function getPendingRealmScenes(param1:Array) : Call
      {
         return fetchFromPlayerService("getPendingRealmScenes",param1);
      }
      
      public function getRandomWinner(param1:Array) : Call
      {
         return fetchFromPlayerService("getRandomWinner",param1);
      }
      
      public function trackSceneLoaded(param1:String) : Call
      {
         var _loc2_:BrainTrackingData = BrainTrackingData.instanceFromInitializer({
            "event":"SceneLoaded",
            "choice":param1
         });
         return trackBrainEvent(_loc2_);
      }
      
      public function trackEventCompleted(param1:String) : Call
      {
         var _loc2_:BrainTrackingData = BrainTrackingData.instanceFromInitializer({
            "eventName":"CompleteEvent",
            "choice":param1
         });
         return trackBrainEvent(_loc2_);
      }
      
      public function trackItemAdded(param1:String) : Call
      {
         var _loc2_:BrainTrackingData = BrainTrackingData.instanceFromInitializer({
            "eventName":"GotItem",
            "choice":param1
         });
         return trackBrainEvent(_loc2_);
      }
      
      public function trackBrainEvent(param1:BrainTrackingData) : Call
      {
         var _loc2_:Call = new Call("BrainService/track",param1);
         gateway.talk(_loc2_);
         return _loc2_;
      }
      
      public function authDataIsUsable(param1:Object) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(!("login" in param1))
         {
            return false;
         }
         if(!param1.login)
         {
            return false;
         }
         if(!("pass_hash" in param1))
         {
            return false;
         }
         if(!param1.pass_hash)
         {
            return false;
         }
         if(!("dbid" in param1))
         {
            return false;
         }
         if(!param1.dbid)
         {
            return false;
         }
         return true;
      }
      
      private function fetchFromPlayerService(param1:String, param2:Object) : Call
      {
         return callPlayerService("fetch",param1,param2);
      }
      
      private function saveToPlayerService(param1:String, param2:Object) : Call
      {
         return callPlayerService("save",param1,param2);
      }
      
      private function callPlayerService(param1:String, param2:String, param3:Object) : Call
      {
         var _loc5_:Object = gatewayManager.credentials;
         var _loc4_:Call = new Call("PlayerService/" + param1,param2);
         if(_loc5_)
         {
            _loc4_.addParams(_loc5_,param3);
            sendCall(_loc4_);
         }
         else
         {
            _loc4_.addParams(param3);
            _loc4_.fault = "Didn\'t send to \'PlayerService/" + param1 + "/" + param2 + "\', no usable credentials found.";
         }
         return _loc4_;
      }
      
      private function onAMFPHPResult(param1:CallEvent) : void
      {
         var _loc2_:PopResponse = new PopResponse(7);
         if(param1.result)
         {
            _loc2_.updateFromObject(param1.result);
         }
         else
         {
            _loc2_.status = 22;
            _loc2_.error = "Unexpected null AMFPHP result";
         }
         responsePending.dispatch(param1.callId,_loc2_);
      }
      
      private function onAMFPHPError(param1:CallEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PopResponse = new PopResponse(22);
         if(param1.fault)
         {
            _loc3_ = "Unknown AMFPHP error";
            if(param1.fault.description)
            {
               _loc3_ = param1.fault.description;
            }
            else if(param1.fault.faultString)
            {
               _loc3_ = param1.fault.faultString;
            }
            else if(param1.fault.faultDetail)
            {
               _loc3_ = param1.fault.faultDetail;
            }
            _loc2_.error = _loc3_;
         }
         else
         {
            _loc2_.error = "It\'s a strange thing: this error event has no fault property";
         }
         responsePending.dispatch(param1.callId,_loc2_);
      }
   }
}

