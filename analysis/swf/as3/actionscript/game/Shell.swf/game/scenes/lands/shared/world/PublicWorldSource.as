package game.scenes.lands.shared.world
{
   import engine.ShellApi;
   import engine.util.Command;
   import flash.utils.ByteArray;
   import game.data.comm.PopResponse;
   import game.proxy.DataStoreRequest;
   import game.proxy.PopDataStoreRequest;
   
   public class PublicWorldSource extends RemoteWorldSource
   {
      
      protected var pageOffset:int = 0;
      
      protected var realmsPerPage:int = 10;
      
      public function PublicWorldSource(shell:ShellApi, galaxy:LandGalaxy)
      {
         super(shell,galaxy);
      }
      
      public function loadPublicRealms(onLoaded:Function = null) : void
      {
         this.galaxy.isPublicGalaxy = true;
         var req:DataStoreRequest = PopDataStoreRequest.publicRealmsRetrievalRequest(this.realmsPerPage,this.pageOffset);
         this.shellApi.siteProxy.retrieve(req,Command.create(this.onPublicRealmsLoaded,onLoaded));
      }
      
      override public function tryLoadScene(realm:LandRealmData, sceneX:int, sceneY:int, callback:Function = null) : Boolean
      {
         var scene:LandSceneData = realm.createEmptyScene(sceneX,sceneY);
         shellApi.siteProxy.retrieve(PopDataStoreRequest.realmSceneRetrievalRequest(realm.id,sceneX,"public"),Command.create(this.onSceneLoaded,scene,callback));
         return true;
      }
      
      public function loadAvatarName(realm:LandRealmData, callback:Function) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.avatarDataRetrievalRequest(realm.creator_login);
         this.shellApi.siteProxy.retrieve(req,Command.create(this.onAvatarData,realm,callback));
      }
      
      override public function saveSceneAndThumbnail(thumbData:ByteArray, onSaved:Function) : void
      {
         var realm:LandRealmData = this.galaxy.curRealm;
         shellApi.siteProxy.store(PopDataStoreRequest.realmLocationStorageRequest(realm.id,realm.curLoc.x,realm.playerPosition.x,realm.playerPosition.y),null);
         if(Boolean(onSaved))
         {
            onSaved(true,0);
         }
      }
      
      override public function saveCurScene(onSaved:Function = null) : void
      {
         var realm:LandRealmData = this.galaxy.curRealm;
         shellApi.siteProxy.store(PopDataStoreRequest.realmLocationStorageRequest(realm.id,realm.curLoc.x,realm.playerPosition.x,realm.playerPosition.y),null);
         if(Boolean(onSaved))
         {
            onSaved(true,0);
         }
      }
      
      public function likeRealm(realmId:uint, callback:Function = null) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.realmRatingStorageRequest(realmId,1);
         this.shellApi.siteProxy.store(req,Command.create(this.onRealmLiked,realmId,callback));
      }
      
      public function flagRealm(realmId:uint) : void
      {
      }
      
      public function setApproveStatus(realmId:uint, approveStatus:int) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.realmApprovalStatusStorageRequest(realmId,approveStatus);
         shellApi.siteProxy.retrieve(req,this.onApproveStatusSaved);
      }
      
      private function onApproveStatusSaved(result:PopResponse) : void
      {
         if(!result.succeeded)
         {
            return;
         }
         this.shellApi.logWWW(this.getObjectString(result.data));
      }
      
      private function onAvatarData(result:PopResponse, realm:LandRealmData, callback:Function) : void
      {
         var data:Object = null;
         if(result.succeeded)
         {
            data = result.data;
            if(data && data.first_name && data.last_name)
            {
               realm.avatar_name = data.first_name + " " + data.last_name;
               if(Boolean(callback))
               {
                  callback(realm.avatar_name);
                  return;
               }
            }
         }
         if(Boolean(callback))
         {
            callback(null);
         }
      }
      
      protected function onPublicRealmsLoaded(result:PopResponse, onLoaded:Function) : void
      {
         var galaxyObj:Object = null;
         if(result.succeeded)
         {
            this.galaxy.clearAllRealms();
            galaxyObj = result.data.public_realms;
            if(galaxyObj == null)
            {
               this.shellApi.logWWW("ERROR: NO REALMS OBJECT FOUND");
               if(Boolean(onLoaded))
               {
                  onLoaded("");
               }
               return;
            }
            super.createGalaxyFromObject(galaxyObj);
         }
         if(Boolean(onLoaded))
         {
            onLoaded(result.error);
         }
      }
      
      protected function onRealmLiked(result:PopResponse, realmId:int, callback:Function) : void
      {
         var realm:LandRealmData = this.galaxy.getRealmById(realmId);
         if(realm == null)
         {
            if(Boolean(callback))
            {
               callback(null,false);
            }
            return;
         }
         if(result.succeeded)
         {
            realm.rating++;
         }
         if(Boolean(callback))
         {
            callback(realm,result.succeeded);
         }
      }
   }
}

