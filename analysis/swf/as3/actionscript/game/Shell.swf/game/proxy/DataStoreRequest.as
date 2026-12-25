package game.proxy
{
   import ash.core.Entity;
   import com.adobe.crypto.*;
   import engine.group.Scene;
   import flash.net.URLVariables;
   import flash.utils.ByteArray;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.ProxyUtils;
   
   public class DataStoreRequest
   {
      
      public static const STORAGE_REQUEST_TYPE:uint = 1;
      
      public static const RETRIEVAL_REQUEST_TYPE:uint = 2;
      
      public static const INTERNAL_REQUEST_TYPE:uint = 3;
      
      public static const DELETION_REQUEST_TYPE:uint = 4;
      
      public static const SERVER_STATUS:uint = 1;
      
      public static const PLAYER_LOOK:uint = 2;
      
      public static const CLOSET_LOOKS:uint = 3;
      
      public static const CLOSET_LOOK:uint = 4;
      
      public static const DELETE_CLOSET_LOOK:uint = 5;
      
      public static const SCENE_PHOTO:uint = 6;
      
      public static const SCENE_VISIT:uint = 7;
      
      public static const USER_FIELDS:uint = 8;
      
      public static const USER_TRIBE:uint = 9;
      
      public static const ISLAND_START:uint = 10;
      
      public static const ISLAND_FINISH:uint = 11;
      
      public static const ISLAND_RESET:uint = 12;
      
      public static const GAIN_ITEM:uint = 13;
      
      public static const REMOVE_ITEM:uint = 14;
      
      public static const COMPLETE_EVENT:uint = 15;
      
      public static const DELETE_EVENT:uint = 16;
      
      public static const FEATURE_STATUS:uint = 17;
      
      public static const USER_PREFERENCES:uint = 18;
      
      public static const CREDENTIALS:uint = 19;
      
      public static const USER_INFO:uint = 20;
      
      public static const AVATAR_DATA:uint = 21;
      
      public static const PLAYER_INFO:uint = 22;
      
      public static const LOGOUT:uint = 23;
      
      public static const ACTIVITY_STATE:uint = 24;
      
      public static const XAPI_STATEMENT:uint = 25;
      
      public static const ME_DATA:uint = 26;
      
      public static const GAME_IMAGE:uint = 27;
      
      public static const MAX_CLOSET_LOOKS:uint = 30;
      
      public static const PASSWORD_CHANGE:uint = 31;
      
      public static const PARENTAL_EMAIL:uint = 32;
      
      public static const PLAYER_CREDITS:uint = 33;
      
      public static const HIGH_SCORE:uint = 34;
      
      public static const INVENTORY_ITEM_INFO:uint = 35;
      
      public static const LAST_SCENES:uint = 36;
      
      public static const ISLAND_COMPLETIONS:uint = 37;
      
      public static const DEFAULT_TIMEOUT:uint = 1000;
      
      public var requestType:uint = 2;
      
      public var dataDescriptor:uint;
      
      public var requestData:URLVariables;
      
      public var requestTimeoutMillis:uint;
      
      public function DataStoreRequest(param1:uint = 2, param2:uint = 0, param3:URLVariables = null)
      {
         super();
         requestType = param1;
         if(0 < param2)
         {
            dataDescriptor = param2;
         }
         if(param3)
         {
            requestData = param3;
         }
      }
      
      public static function playerLookStorageRequest(param1:Entity, param2:LookData) : DataStoreRequest
      {
         var _loc4_:String = new LookConverter().getLookStringFromLookData(param2,param1);
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 2;
         _loc3_.requestData = new URLVariables();
         _loc3_.requestData.look = _loc4_;
         return _loc3_;
      }
      
      public static function passwordChangeStorageRequest(param1:String, param2:String, param3:String) : DataStoreRequest
      {
         var _loc4_:DataStoreRequest = storageRequest();
         _loc4_.dataDescriptor = 31;
         var _loc5_:URLVariables = new URLVariables();
         _loc5_.login = param1;
         _loc5_.pass_hash = MD5.hash(param2.toLowerCase());
         _loc5_.pass_hash_new = MD5.hash(param3.toLowerCase());
         _loc4_.requestData = _loc5_;
         return _loc4_;
      }
      
      public static function parentalEmailStatusRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = retrievalRequest();
         _loc1_.dataDescriptor = 32;
         _loc1_.requestData = new URLVariables("action=hasParentEmail");
         return _loc1_;
      }
      
      public static function parentalEmailUpdateRequest(param1:String) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = storageRequest();
         _loc2_.dataDescriptor = 32;
         var _loc3_:URLVariables = new URLVariables("action=insertParentEmail");
         _loc3_.parent_email = param1;
         _loc2_.requestData = _loc3_;
         return _loc2_;
      }
      
      public static function playerCreditsRetrievalRequest(param1:uint = 5, param2:uint = 0) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = retrievalRequest();
         _loc3_.dataDescriptor = 33;
         _loc3_.requestData = new URLVariables("limit=" + param1 + "&offset=" + param2);
         return _loc3_;
      }
      
      public static function highScoreStorageRequest(param1:String, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 34;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.game = param1;
         _loc4_.score = param2;
         _loc3_.requestData = _loc4_;
         return _loc3_;
      }
      
      public static function lastScenesRetrievalRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = retrievalRequest();
         _loc1_.dataDescriptor = 36;
         return _loc1_;
      }
      
      public static function islandCompletionsRetrievalRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = retrievalRequest();
         _loc1_.dataDescriptor = 37;
         return _loc1_;
      }
      
      public static function settingsRetrievalRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = retrievalRequest();
         _loc1_.dataDescriptor = 18;
         return _loc1_;
      }
      
      public static function settingsStorageRequest(param1:Number, param2:Number, param3:Number, param4:Number, param5:int) : DataStoreRequest
      {
         var _loc6_:DataStoreRequest = storageRequest();
         _loc6_.dataDescriptor = 18;
         var _loc7_:URLVariables = new URLVariables();
         _loc7_.musicVolume = param1;
         _loc7_.sfxVolume = param2;
         _loc7_.dialogSpeed = param3;
         _loc7_.qualityLevel = param4;
         _loc7_.preferredLanguage = param5;
         _loc6_.requestData = _loc7_;
         return _loc6_;
      }
      
      public static function closetLooksRetrievalRequest(param1:uint = 30, param2:uint = 0) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = retrievalRequest();
         _loc3_.dataDescriptor = 3;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.numLooks = param1;
         _loc4_.offset = param2;
         _loc3_.requestData = _loc4_;
         return _loc3_;
      }
      
      public static function closetLookStorageRequest(param1:LookData) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = storageRequest();
         _loc2_.dataDescriptor = 4;
         var _loc3_:URLVariables = new URLVariables();
         _loc3_.lookData = param1;
         _loc2_.requestData = _loc3_;
         return _loc2_;
      }
      
      public static function closetLookDeletionRequest(param1:String) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = storageRequest();
         _loc2_.dataDescriptor = 5;
         var _loc3_:URLVariables = new URLVariables();
         _loc3_.lookItemID = param1;
         _loc2_.requestData = _loc3_;
         return _loc2_;
      }
      
      public static function scenePhotoStorageRequest(param1:String, param2:String, param3:LookData) : DataStoreRequest
      {
         var _loc4_:DataStoreRequest = storageRequest();
         _loc4_.dataDescriptor = 6;
         var _loc5_:URLVariables = new URLVariables();
         _loc5_.photoID = param1;
         _loc5_.setID = param2;
         _loc5_.lookData = param3;
         _loc4_.requestData = _loc5_;
         return _loc4_;
      }
      
      public static function gameImageStorageRequest(param1:ByteArray, param2:String, param3:XML = null, param4:String = null) : DataStoreRequest
      {
         var _loc5_:DataStoreRequest = storageRequest();
         _loc5_.dataDescriptor = 27;
         var _loc6_:URLVariables = new URLVariables();
         _loc6_.imageData = param1;
         _loc6_.imageFormat = param2;
         if(param3)
         {
            _loc6_.xmlData = param3;
         }
         if(param4)
         {
            _loc6_.campaign = param4;
         }
         _loc5_.requestData = _loc6_;
         return _loc5_;
      }
      
      public static function sceneVisitStorageRequest(param1:Scene, param2:Number, param3:Number, param4:String) : DataStoreRequest
      {
         var _loc5_:DataStoreRequest = storageRequest();
         _loc5_.dataDescriptor = 7;
         var _loc6_:URLVariables = new URLVariables();
         _loc6_.scene = param1;
         _loc6_.playerX = param2;
         _loc6_.playerY = param3;
         _loc6_.playerDirection = param4;
         _loc5_.requestData = _loc6_;
         return _loc5_;
      }
      
      public static function userFieldStorageRequest(param1:String, param2:*, param3:String) : DataStoreRequest
      {
         var _loc4_:DataStoreRequest = storageRequest();
         _loc4_.dataDescriptor = 8;
         var _loc5_:URLVariables = new URLVariables();
         _loc5_.fieldID = param1;
         _loc5_.fieldValue = param2;
         _loc5_.islandName = param3;
         _loc4_.requestData = _loc5_;
         return _loc4_;
      }
      
      public static function userFieldRetrievalRequest(param1:String, param2:String = "") : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = retrievalRequest();
         _loc3_.dataDescriptor = 8;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.fieldID = param1;
         _loc4_.islandName = param2;
         _loc3_.requestData = _loc4_;
         return _loc3_;
      }
      
      public static function userFieldsRetrievalRequest(param1:Array, param2:String = "") : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = retrievalRequest();
         _loc3_.dataDescriptor = 8;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.fieldIDs = param1;
         _loc4_.islandName = param2;
         _loc3_.requestData = _loc4_;
         return _loc3_;
      }
      
      public static function userTribeRetrievalRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = retrievalRequest();
         _loc1_.dataDescriptor = 9;
         return _loc1_;
      }
      
      public static function islandStartStorageRequest(param1:String, param2:Boolean = false) : DataStoreRequest
      {
         var _loc4_:String = param2 ? ProxyUtils.convertIslandToAS2Format(param1) : ProxyUtils.convertIslandToServerFormat(param1);
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 10;
         _loc3_.requestData = new URLVariables("islandName=" + _loc4_);
         return _loc3_;
      }
      
      public static function islandFinishStorageRequest(param1:String) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = storageRequest();
         _loc2_.dataDescriptor = 11;
         _loc2_.requestData = new URLVariables("islandName=" + param1);
         return _loc2_;
      }
      
      public static function islandResetStorageRequest(param1:String, param2:Boolean = false) : DataStoreRequest
      {
         var _loc4_:String = param2 ? ProxyUtils.convertIslandToAS2Format(param1) : ProxyUtils.convertIslandToServerFormat(param1);
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 12;
         _loc3_.requestData = new URLVariables("islandName=" + _loc4_);
         return _loc3_;
      }
      
      public static function eventsCompletedStorageRequest(param1:Array, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 15;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.events = param1;
         _loc4_.islandName = param2;
         _loc3_.requestData = _loc4_;
         return _loc3_;
      }
      
      public static function eventsDeletedStorageRequest(param1:Array, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 16;
         var _loc4_:URLVariables = new URLVariables();
         _loc4_.events = param1;
         _loc4_.islandName = param2;
         _loc3_.requestData = _loc4_;
         return _loc3_;
      }
      
      public static function itemGainedStorageRequest(param1:String, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 13;
         _loc3_.requestData = new URLVariables("itemName=" + param1 + "&itemType=" + param2);
         return _loc3_;
      }
      
      public static function itemRemovedStorageRequest(param1:String, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = 14;
         _loc3_.requestData = new URLVariables("itemName=" + param1 + "&itemType=" + param2);
         return _loc3_;
      }
      
      public static function featureStatusRequest(param1:String) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = retrievalRequest();
         _loc2_.dataDescriptor = 17;
         _loc2_.requestData = new URLVariables("featureName=" + param1);
         return _loc2_;
      }
      
      public static function credentialsRequest(param1:String, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = retrievalRequest();
         _loc3_.dataDescriptor = 19;
         _loc3_.requestData = new URLVariables("username=" + param1 + "&password=" + param2);
         return _loc3_;
      }
      
      public static function userInfoRequest(param1:String) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = retrievalRequest();
         _loc2_.dataDescriptor = 20;
         _loc2_.requestData = new URLVariables("token=" + param1);
         return _loc2_;
      }
      
      public static function itemInfoRetrievalRequest(param1:Array) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = retrievalRequest();
         _loc2_.dataDescriptor = 35;
         var _loc3_:URLVariables = new URLVariables();
         _loc3_.item_ids = param1;
         _loc2_.requestData = _loc3_;
         return _loc2_;
      }
      
      public static function meDataRequest(param1:String = null) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = retrievalRequest();
         _loc2_.dataDescriptor = 26;
         return _loc2_;
      }
      
      public static function logoutRequest(param1:String) : DataStoreRequest
      {
         var _loc2_:DataStoreRequest = storageRequest();
         _loc2_.dataDescriptor = 23;
         _loc2_.requestData = new URLVariables("token=" + param1);
         return _loc2_;
      }
      
      public static function xAPIStatementStorageRequest(param1:String, param2:String, param3:URLVariables) : DataStoreRequest
      {
         var _loc4_:DataStoreRequest = storageRequest();
         _loc4_.dataDescriptor = 25;
         _loc4_.requestData = new URLVariables("verbID=" + param2 + "&activityID=" + param1);
         for(var _loc5_:String in param3)
         {
            _loc4_.requestData[_loc5_] = param3[_loc5_];
         }
         return _loc4_;
      }
      
      public static function avatarLookStorageRequest(param1:String) : DataStoreRequest
      {
         trace("DataStoreRequest::playerLookStorageRequest() look",param1);
         return profileStorageRequest(21,new URLVariables("lookString=" + param1));
      }
      
      public static function playerLookRetrievalRequest(param1:String, param2:String = "") : DataStoreRequest
      {
         return profileRetrievalRequest(21,param1,param2);
      }
      
      public static function playerPrefsRetrievalRequest(param1:String, param2:String = "") : DataStoreRequest
      {
         return profileRetrievalRequest(18,param1,param2);
      }
      
      public static function playerPrefsStorageRequest(param1:Number, param2:Number, param3:Number, param4:String) : DataStoreRequest
      {
         var _loc5_:URLVariables = new URLVariables();
         _loc5_.musicVolume = param1;
         _loc5_.effectsVolume = param2;
         _loc5_.dialogSpeed = param3;
         _loc5_.language = param4;
         return profileStorageRequest(18,_loc5_);
      }
      
      public static function playerInfoStorageRequest(param1:Scene, param2:Number, param3:Number, param4:String) : DataStoreRequest
      {
         var _loc5_:String = JSON.stringify({
            "scene_name":ClassUtils.getNameByObject(param1),
            "x":param2,
            "y":param3,
            "direction":param4
         });
         return profileStorageRequest(22,new URLVariables("playerInfo=" + _loc5_));
      }
      
      public static function playerInfoRetrievalRequest(param1:String, param2:String = "") : DataStoreRequest
      {
         return profileRetrievalRequest(22,param1,param2);
      }
      
      private static function profileStorageRequest(param1:uint, param2:URLVariables) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = storageRequest();
         _loc3_.dataDescriptor = param1;
         _loc3_.requestData = param2;
         return _loc3_;
      }
      
      private static function profileRetrievalRequest(param1:uint, param2:String, param3:String = "") : DataStoreRequest
      {
         var _loc4_:DataStoreRequest = retrievalRequest();
         _loc4_.dataDescriptor = param1;
         _loc4_.requestData = new URLVariables("userName=" + param2);
         if(DataUtils.validString(param3))
         {
            _loc4_.requestData.avatarName = param3;
         }
         return _loc4_;
      }
      
      public static function activityStateStorageRequest(param1:String, param2:String, param3:URLVariables) : DataStoreRequest
      {
         var _loc4_:DataStoreRequest = storageRequest();
         _loc4_.dataDescriptor = 24;
         _loc4_.requestData = param3;
         return _loc4_;
      }
      
      public static function activityStateRetrievalRequest(param1:String, param2:String) : DataStoreRequest
      {
         var _loc3_:DataStoreRequest = retrievalRequest();
         _loc3_.dataDescriptor = 24;
         _loc3_.requestData = new URLVariables("activityID=" + param1 + "&stateID=" + param2);
         return _loc3_;
      }
      
      public static function storageRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = new DataStoreRequest();
         _loc1_.requestType = 1;
         return _loc1_;
      }
      
      public static function retrievalRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = new DataStoreRequest();
         _loc1_.requestType = 2;
         return _loc1_;
      }
      
      public static function internalRequest() : DataStoreRequest
      {
         var _loc1_:DataStoreRequest = new DataStoreRequest();
         _loc1_.requestType = 3;
         return _loc1_;
      }
   }
}

