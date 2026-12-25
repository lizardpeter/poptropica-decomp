package game.scenes.lands.shared.world
{
   import engine.ShellApi;
   import engine.util.Command;
   import game.data.comm.PopResponse;
   import game.proxy.DataStoreRequest;
   import game.proxy.PopDataStoreRequest;
   
   public class PendingWorldSource extends RemoteWorldSource
   {
      
      protected var realmOffset:int = 0;
      
      protected var realmsPerPage:int = 10;
      
      public var totalPendingRealms:int;
      
      public function PendingWorldSource(shell:ShellApi, galaxy:LandGalaxy)
      {
         super(shell,galaxy);
      }
      
      public function advancePage(onLoaded:Function = null) : void
      {
         this.realmOffset += this.realmsPerPage;
         this.loadPendingRealms(onLoaded);
      }
      
      public function resetPage() : void
      {
         this.realmOffset = 0;
      }
      
      public function loadPendingRealms(onLoaded:Function = null) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.pendingRealmsRetrievalRequest(this.realmsPerPage,this.realmOffset);
         shellApi.siteProxy.retrieve(req,Command.create(this.onPendingRealmsRetrieved,onLoaded));
      }
      
      override public function tryLoadScene(realm:LandRealmData, sceneX:int, sceneY:int, callback:Function = null) : Boolean
      {
         var req:DataStoreRequest = PopDataStoreRequest.pendingRealmScenesRetrievalRequest(realm.id,sceneX,sceneX);
         shellApi.siteProxy.retrieve(req,Command.create(this.onPendingScenesLoaded,realm,callback));
         return true;
      }
      
      public function markPopular(realmId:uint, callback:Function = null) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.realmRatingStorageRequest(realmId,100);
         this.shellApi.siteProxy.store(req,Command.create(this.onRealmLiked,realmId,callback));
      }
      
      public function loadPendingScenes(realm:LandRealmData, callback:Function) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.pendingRealmScenesRetrievalRequest(realm.id,0,realm.realmSize - 1);
         shellApi.siteProxy.retrieve(req,Command.create(this.onPendingScenesLoaded,realm,callback));
      }
      
      public function approveRealm(realmId:uint, callback:Function = null) : void
      {
         this.shellApi.logWWW("ATTEMPTING TO APPROVE REALM");
         var req:DataStoreRequest = PopDataStoreRequest.realmApprovalStatusStorageRequest(realmId,2);
         shellApi.siteProxy.store(req,Command.create(this.onRealmStatusChanged,callback));
      }
      
      public function rejectRealm(realmId:uint, callback:Function = null) : void
      {
         this.shellApi.logWWW("ATTEMPTING TO REJECT REALM");
         var req:DataStoreRequest = PopDataStoreRequest.realmApprovalStatusStorageRequest(realmId,4);
         shellApi.siteProxy.store(req,Command.create(this.onRealmStatusChanged,callback));
      }
      
      private function onRealmStatusChanged(result:PopResponse, callback:Function = null) : void
      {
         if(!result.succeeded)
         {
            this.shellApi.logWWW("APPROVE STATUS FAIL: " + result.toString());
         }
         else
         {
            this.totalPendingRealms--;
         }
         if(Boolean(callback))
         {
            callback(result.succeeded);
         }
      }
      
      private function onPendingScenesLoaded(result:PopResponse, realm:LandRealmData, callback:Function) : void
      {
         var scenes:Object = null;
         var sceneData:LandSceneData = null;
         if(result.succeeded)
         {
            this.shellApi.logWWW("PENDING SCENE LOG:\n" + this.getObjectString(result.data));
            scenes = result.data.scenes;
            if(scenes != null)
            {
               for(var i:int in scenes)
               {
                  sceneData = realm.getSceneData(i,0);
                  if(!sceneData)
                  {
                     sceneData = realm.createEmptyScene(i,0);
                  }
                  sceneData.xmlData = new XML(scenes[i].file_data);
               }
            }
            else
            {
               this.shellApi.logWWW("ERROR: NO SCENES OBJECT");
            }
         }
         else
         {
            this.shellApi.logWWW("ERROR LOADING REALM SCENES: " + result.error);
         }
         if(Boolean(callback))
         {
            callback(result.succeeded);
         }
      }
      
      private function onPendingRealmsRetrieved(result:PopResponse, onLoaded:Function) : void
      {
         var galaxyObj:Object = null;
         if(result.succeeded)
         {
            this.galaxy.clearAllRealms();
            if(result.data.pending_realm_count != null)
            {
               this.totalPendingRealms = result.data.pending_realm_count;
            }
            else
            {
               this.shellApi.logWWW("ERROR: NO PENDING REALM COUNT");
            }
            galaxyObj = result.data.realms;
            if(galaxyObj == null)
            {
               this.shellApi.logWWW("ERROR: NO REALMS OBJECT FOUND");
               if(Boolean(onLoaded))
               {
                  onLoaded(false);
               }
               return;
            }
            super.createGalaxyFromObject(galaxyObj);
         }
         else
         {
            this.shellApi.logWWW("PENDING REALMS FAIL: " + result.toString());
         }
         if(Boolean(onLoaded))
         {
            onLoaded(result.succeeded);
         }
      }
      
      protected function onRealmLiked(result:PopResponse, realmId:int, callback:Function) : void
      {
         if(Boolean(callback))
         {
            callback(result.succeeded);
         }
      }
   }
}

