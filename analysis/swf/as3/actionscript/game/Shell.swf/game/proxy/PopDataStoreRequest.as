package game.proxy
{
   import flash.net.URLVariables;
   import flash.utils.ByteArray;
   import game.data.ads.PlayerContext;
   import game.util.ProxyUtils;
   
   public class PopDataStoreRequest extends DataStoreRequest
   {
      
      public static const PLAYER_CAMPAIGNS:uint = 102;
      
      public static const ACTIVE_CAMPAIGNS:uint = 103;
      
      public static const MEMBER_STATUS:uint = 104;
      
      public static const NEW_REALM:uint = 105;
      
      public static const PLAYER_REALMS:uint = 106;
      
      public static const REALM_INFO:uint = 107;
      
      public static const REALM_SCENE:uint = 108;
      
      public static const REALM_SCENE_MAP:uint = 109;
      
      public static const DELETE_REALM:uint = 110;
      
      public static const REALMS_LAST_SCENE:uint = 111;
      
      public static const REALM_LAST_SCENE_BY_ID:uint = 112;
      
      public static const ITEM_COUNT:uint = 113;
      
      public static const INCREMENT_ITEM_COUNT:uint = 114;
      
      public static const REALM_ITEMS:uint = 115;
      
      public static const REALM_ITEMS_BY_TYPE:uint = 116;
      
      public static const USER_POPTANIUM:uint = 117;
      
      public static const USER_EXPERIENCE:uint = 118;
      
      public static const USER_STATS:uint = 119;
      
      public static const VISIT_REALM:uint = 120;
      
      public static const VISIT_REALM_SCENE:uint = 121;
      
      public static const REALM_LOCATION:uint = 122;
      
      public static const REALM_SHARE_STATUS:uint = 123;
      
      public static const SCENE_SHARE_STATUS:uint = 124;
      
      public static const REALM_APPROVAL_STATUS:uint = 125;
      
      public static const SCENE_APPROVAL_STATUS:uint = 126;
      
      public static const REALM_RATING:uint = 127;
      
      public static const SCENE_RATING:uint = 128;
      
      public static const PUBLIC_REALMS:uint = 129;
      
      public static const PENDING_REALMS:uint = 130;
      
      public static const AVATAR_DATA:uint = 131;
      
      public static const ISLAND_INFO:uint = 133;
      
      public static const LAST_SCENE:uint = 134;
      
      public static const PENDING_REALM_SCENES:uint = 135;
      
      public static const LOGIN:uint = 666;
      
      public static const RANDOM_WINNER:uint = 777;
      
      public function PopDataStoreRequest(type:uint = 2, descriptor:uint = 0, data:URLVariables = null)
      {
         super(type,descriptor,data);
      }
      
      public static function memberStatusRequest() : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 104;
         return instance;
      }
      
      public static function playerCampaignsRequest(context:PlayerContext) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 102;
         var data:URLVariables = new URLVariables();
         data.playerContext = context;
         instance.requestData = data;
         return instance;
      }
      
      public static function activeCampaignsRequest(types:Array) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 103;
         var data:URLVariables = new URLVariables();
         data.types = types;
         instance.requestData = data;
         return instance;
      }
      
      public static function newRealmStorageRequest(realmName:String, biomeName:String, realmSize:int, realmSeed:uint) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 105;
         var realmData:URLVariables = new URLVariables();
         realmData.realmName = realmName;
         realmData.biomeName = biomeName;
         realmData.realmSize = realmSize;
         realmData.realmSeed = realmSeed;
         instance.requestData = realmData;
         return instance;
      }
      
      public static function realmsRetrievalRequest(realmCreator:String) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 106;
         instance.requestData = new URLVariables("creator=" + realmCreator);
         return instance;
      }
      
      public static function realmInfoStorageRequest(realmID:int, realmName:String, biomeName:String, realmSize:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 107;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.realmName = realmName;
         data.biomeName = biomeName;
         data.realmSize = realmSize;
         instance.requestData = data;
         return instance;
      }
      
      public static function realmInfoRetrievalRequest(realmID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 107;
         instance.requestData = new URLVariables("realmID=" + realmID);
         return instance;
      }
      
      public static function realmSceneStorageRequest(realmID:int, sceneID:int, biomeName:String, filePath:String, thumbnailData:ByteArray, sharedStatus:int, xPos:Number = NaN, yPos:Number = NaN) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 108;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.sceneID = sceneID;
         data.biomeName = biomeName;
         data.filePath = filePath;
         data.thumbnailData = thumbnailData;
         data.sharedStatus = sharedStatus;
         data.xPos = xPos;
         data.yPos = yPos;
         instance.requestData = data;
         return instance;
      }
      
      public static function realmSceneRetrievalRequest(realmID:int, sceneID:int, bucket:String = "") : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 108;
         instance.requestData = new URLVariables("realmID=" + realmID + "&sceneID=" + sceneID + "&bucket=" + bucket);
         if(bucket)
         {
            instance.requestData.bucket = bucket;
         }
         return instance;
      }
      
      public static function realmSceneMapRetrievalRequest(realmID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 109;
         instance.requestData = new URLVariables("realmID=" + realmID);
         return instance;
      }
      
      public static function realmDeletionRequest(realmID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 110;
         instance.requestData = new URLVariables("realmID=" + realmID);
         return instance;
      }
      
      public static function realmsLastSceneRetrievalRequest() : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 111;
         return instance;
      }
      
      public static function realmsLastSceneByRealmIdRetrievalRequest(realmID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 112;
         instance.requestData = new URLVariables("realmID=" + realmID);
         return instance;
      }
      
      public static function itemCountStorageRequest(itemID:int, itemCount:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 113;
         instance.requestData = new URLVariables("itemID=" + itemID + "&itemCount=" + itemCount);
         return instance;
      }
      
      public static function itemCountRetrievalRequest(itemID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 113;
         instance.requestData = new URLVariables("itemID=" + itemID);
         return instance;
      }
      
      public static function itemCountIncrementRequest(itemID:int, amount:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 114;
         instance.requestData = new URLVariables("itemID=" + itemID + "&amount=" + amount);
         return instance;
      }
      
      public static function realmItemsStorageRequest(itemName:String, itemCount:int = 1) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 115;
         instance.requestData = new URLVariables("itemName=" + itemName + "&itemCount=" + itemCount);
         return instance;
      }
      
      public static function realmItemsRetrievalRequest() : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 115;
         return instance;
      }
      
      public static function realmItemsByTypeRetrievalRequest(itemName:String) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 116;
         instance.requestData = new URLVariables("itemName=" + itemName);
         return instance;
      }
      
      public static function userPoptaniumChangeRequest(poptaniumCount:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 117;
         instance.requestData = new URLVariables("poptaniumCount=" + poptaniumCount);
         return instance;
      }
      
      public static function userExperienceChangeRequest(experienceCount:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 118;
         instance.requestData = new URLVariables("experienceCount=" + experienceCount);
         return instance;
      }
      
      public static function userStatsRetrievalRequest() : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 119;
         return instance;
      }
      
      public static function userStatsStorageRequest(poptaniumDelta:int, experienceDelta:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 119;
         instance.requestData = new URLVariables("poptaniumDelta=" + poptaniumDelta + "&experienceDelta=" + experienceDelta);
         return instance;
      }
      
      public static function visitRealmStorageRequest(realmID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 120;
         instance.requestData = new URLVariables("realmID=" + realmID);
         return instance;
      }
      
      public static function visitRealmSceneStorageRequest(realmID:int, sceneID:int, xPos:int, yPos:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 121;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.sceneID = sceneID;
         data.xPos = xPos;
         data.yPos = yPos;
         instance.requestData = data;
         return instance;
      }
      
      public static function realmLocationStorageRequest(realmID:int, sceneID:int, xPos:int, yPos:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 122;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.sceneID = sceneID;
         data.xPos = xPos;
         data.yPos = yPos;
         instance.requestData = data;
         return instance;
      }
      
      public static function realmShareStatusStorageRequest(realmID:int, shareStatus:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 123;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.shareStatus = shareStatus;
         instance.requestData = data;
         return instance;
      }
      
      public static function sceneShareStatusStorageRequest(realmID:int, sceneID:int, shareStatus:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 124;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.sceneID = sceneID;
         data.shareStatus = shareStatus;
         instance.requestData = data;
         return instance;
      }
      
      public static function realmApprovalStatusStorageRequest(realmID:int, approvalStatus:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 125;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.approvalStatus = approvalStatus;
         instance.requestData = data;
         return instance;
      }
      
      public static function sceneApprovalStatusStorageRequest(realmID:int, sceneID:int, approvalStatus:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 126;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.sceneID = sceneID;
         data.approvalStatus = approvalStatus;
         instance.requestData = data;
         return instance;
      }
      
      public static function realmRatingStorageRequest(realmID:int, rating:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 127;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.rating = rating;
         instance.requestData = data;
         return instance;
      }
      
      public static function sceneRatingStorageRequest(realmID:int, sceneID:int, rating:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = storageRequest();
         instance.dataDescriptor = 128;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.sceneID = sceneID;
         data.rating = rating;
         instance.requestData = data;
         return instance;
      }
      
      public static function publicRealmsRetrievalRequest(quantity:int, offset:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 129;
         var data:URLVariables = new URLVariables();
         data.quantity = quantity;
         data.offset = offset;
         instance.requestData = data;
         return instance;
      }
      
      public static function pendingRealmsRetrievalRequest(quantity:int, offset:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 130;
         var data:URLVariables = new URLVariables();
         data.quantity = quantity;
         data.offset = offset;
         instance.requestData = data;
         return instance;
      }
      
      public static function pendingRealmScenesRetrievalRequest(realmID:int, firstSceneID:int, lastSceneID:int) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 135;
         var data:URLVariables = new URLVariables();
         data.realmID = realmID;
         data.firstSceneID = firstSceneID;
         data.lastSceneID = lastSceneID;
         instance.requestData = data;
         return instance;
      }
      
      public static function avatarDataRetrievalRequest(lookupUser:String = "") : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 131;
         if(lookupUser)
         {
            instance.requestData = new URLVariables("lookupUser=" + lookupUser);
         }
         return instance;
      }
      
      public static function loginRequest() : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 666;
         return instance;
      }
      
      public static function islandInfoRetrievalRequest(islands:Array, useAS2Format:Boolean = false) : DataStoreRequest
      {
         var i:int = 0;
         var formattedIslands:Array = [];
         for(i = 0; i < islands.length; )
         {
            formattedIslands.push(useAS2Format ? ProxyUtils.convertIslandToAS2Format(islands[i]) : ProxyUtils.convertIslandToServerFormat(islands[i]));
            i++;
         }
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 133;
         var data:URLVariables = new URLVariables();
         data.islands = formattedIslands;
         instance.requestData = data;
         return instance;
      }
      
      public static function lastSceneRetrievalRequest() : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 134;
         return instance;
      }
      
      public static function getRandomWinner(prizes:Array) : DataStoreRequest
      {
         var instance:DataStoreRequest = retrievalRequest();
         instance.dataDescriptor = 777;
         var data:URLVariables = new URLVariables();
         data.prizes = prizes;
         instance.requestData = data;
         return instance;
      }
   }
}

