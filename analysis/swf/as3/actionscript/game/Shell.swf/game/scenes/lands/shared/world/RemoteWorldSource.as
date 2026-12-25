package game.scenes.lands.shared.world
{
   import engine.ShellApi;
   import engine.util.Command;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.data.comm.PopResponse;
   import game.proxy.DataStoreRequest;
   import game.proxy.PopDataStoreRequest;
   
   public class RemoteWorldSource extends WorldDataSource
   {
      
      protected var shellApi:ShellApi;
      
      public function RemoteWorldSource(shell:ShellApi, galaxy:LandGalaxy)
      {
         super(galaxy);
         this.shellApi = shell;
         this.galaxy = galaxy;
         galaxy.loadSource = "remote";
      }
      
      public function setShareStatus(realm:LandRealmData, shareStatus:int = 1) : void
      {
         var req:DataStoreRequest = PopDataStoreRequest.realmShareStatusStorageRequest(realm.id,shareStatus);
         shellApi.siteProxy.store(req,this.onShareStatusSaved);
         realm.sharedDate = new Date().time / 1000;
      }
      
      override public function tryLoadScene(realm:LandRealmData, sceneX:int, sceneY:int, callback:Function = null) : Boolean
      {
         var scene:LandSceneData = realm.createEmptyScene(sceneX,sceneY);
         shellApi.siteProxy.retrieve(PopDataStoreRequest.realmSceneRetrievalRequest(realm.id,sceneX),Command.create(this.onSceneLoaded,scene,callback));
         return true;
      }
      
      override public function loadGalaxy(onLoaded:Function = null) : void
      {
         this.galaxy.isPublicGalaxy = false;
         shellApi.siteProxy.retrieve(PopDataStoreRequest.realmsRetrievalRequest(shellApi.profileManager.active.login),Command.create(this.onGalaxyLoaded,onLoaded));
      }
      
      public function loadRealm(id:uint, onLoaded:Function = null) : void
      {
         this.shellApi.logWWW("attempting to load realm: " + id);
         this.shellApi.siteProxy.retrieve(PopDataStoreRequest.realmInfoRetrievalRequest(id),Command.create(this.onRealmLoaded,onLoaded));
      }
      
      override public function saveSceneAndThumbnail(thumbData:ByteArray, onSaved:Function) : void
      {
         var curRealm:LandRealmData = this.galaxy.curRealm;
         if(curRealm == null)
         {
            if(Boolean(onSaved))
            {
               onSaved(true,0);
            }
         }
         var curScene:LandSceneData = curRealm.curSceneData;
         if(curScene == null || curScene.xmlData == null)
         {
            if(Boolean(onSaved))
            {
               onSaved(true,0);
            }
            return;
         }
         shellApi.siteProxy.store(PopDataStoreRequest.realmSceneStorageRequest(curRealm.id,curRealm.curLoc.x,curRealm.biome,curScene.xmlData,thumbData,curRealm.shareStatus,curRealm.playerPosition.x,curRealm.playerPosition.y),Command.create(this.onSceneSaved,curRealm,onSaved));
      }
      
      override public function saveCurScene(onSaved:Function = null) : void
      {
         var curRealm:LandRealmData = galaxy.curRealm;
         if(curRealm == null)
         {
            if(Boolean(onSaved))
            {
               onSaved("no current realm");
            }
         }
         var curScene:LandSceneData = curRealm.curSceneData;
         if(curScene == null || curScene.xmlData == null)
         {
            if(Boolean(onSaved))
            {
               onSaved(null);
            }
            return;
         }
         shellApi.siteProxy.store(PopDataStoreRequest.realmSceneStorageRequest(curRealm.id,curRealm.curLoc.x,curRealm.biome,curScene.xmlData,null,curRealm.shareStatus,curRealm.playerPosition.x,curRealm.playerPosition.y),Command.create(this.onSceneSaved,curRealm,onSaved));
      }
      
      public function saveRealmScene(realm:LandRealmData, sceneX:int, onSaved:Function = null) : void
      {
         var curScene:LandSceneData = realm.getSceneData(sceneX,0);
         if(curScene == null || curScene.xmlData == null)
         {
            if(Boolean(onSaved))
            {
               onSaved(null);
            }
            return;
         }
         shellApi.siteProxy.store(PopDataStoreRequest.realmSceneStorageRequest(realm.id,sceneX,realm.biome,curScene.xmlData,null,realm.shareStatus,NaN,NaN),Command.create(this.onSceneSaved,realm,onSaved));
      }
      
      override public function createNewRealm(galaxy:LandGalaxy, biome:String, seed:uint, size:int, name:String, callback:Function) : void
      {
         this.addNewRealm(galaxy,new LandRealmData(biome,seed,size,name),callback);
      }
      
      public function addNewRealm(galaxy:LandGalaxy, realm:LandRealmData, onCreate:Function) : void
      {
         shellApi.siteProxy.store(PopDataStoreRequest.newRealmStorageRequest(realm.name,realm.biome,realm.realmSize,realm.seed),Command.create(this.onRealmCreated,realm,onCreate));
      }
      
      public function saveExistingRealm(realm:LandRealmData, onComplete:Function) : void
      {
         shellApi.siteProxy.store(PopDataStoreRequest.newRealmStorageRequest(realm.name,realm.biome,realm.realmSize,realm.seed),Command.create(this.onExistingRealmSaved,realm,onComplete));
      }
      
      override public function visitRealm(realm:LandRealmData) : void
      {
         realm.last_visit_time = new Date().getTime() / 1000;
         shellApi.siteProxy.store(PopDataStoreRequest.visitRealmStorageRequest(realm.id),onRealmVisited);
      }
      
      override public function visitScene(realm:LandRealmData) : void
      {
         shellApi.siteProxy.store(PopDataStoreRequest.visitRealmSceneStorageRequest(realm.id,realm.curLoc.x,realm.playerPosition.x,realm.playerPosition.y),onSceneVisited);
      }
      
      override public function saveSceneLocation(realm:LandRealmData) : void
      {
         shellApi.siteProxy.store(PopDataStoreRequest.realmLocationStorageRequest(realm.id,realm.curLoc.x,realm.playerPosition.x,realm.playerPosition.y),null);
      }
      
      public function destroyRealmById(galaxy:LandGalaxy, realmId:uint, callback:Function) : void
      {
         galaxy.removeRealmById(realmId);
         shellApi.siteProxy.store(PopDataStoreRequest.realmDeletionRequest(realmId),Command.create(this.onRealmDestroyed,callback));
      }
      
      override public function destroyRealm(realm:LandRealmData, callback:Function) : void
      {
         galaxy.removeRealm(realm);
         shellApi.siteProxy.store(PopDataStoreRequest.realmDeletionRequest(realm.id),Command.create(this.onRealmDestroyed,callback));
      }
      
      override public function loadServerGalaxy(shell:ShellApi, worldPath:String, onLoaded:Function = null) : void
      {
         super.loadServerGalaxy(shellApi,worldPath,Command.create(this.onServerGalaxyLoaded,onLoaded));
         this.galaxy.loadSource = "remote";
      }
      
      protected function onServerGalaxyLoaded(error:String, cb:Function) : void
      {
         var i:int = 0;
         if(error != null)
         {
            if(Boolean(cb))
            {
               cb(error);
            }
            return;
         }
         var realms:Vector.<LandRealmData> = this.galaxy.getRealms();
         for(i = realms.length - 1; i >= 0; )
         {
            this.saveExistingRealm(realms[i],null);
            i--;
         }
         if(!this.galaxy.curRealm)
         {
            this.galaxy.setCurRealm(realms[0]);
         }
         if(Boolean(cb))
         {
            cb(error);
         }
      }
      
      protected function onSceneLoaded(result:PopResponse, scene:LandSceneData, callback:Function) : void
      {
         if(!result.succeeded)
         {
            this.galaxy.curRealm.deleteSceneData(this.galaxy.curRealm.curLoc.x,0);
            if(Boolean(callback))
            {
               callback(scene,result.succeeded);
            }
            return;
         }
         var resultObj:Object = result.data;
         if(result.data.file_data)
         {
            scene.xmlData = new XML(result.data.file_data);
         }
         if(Boolean(callback))
         {
            callback(scene,result.succeeded);
         }
      }
      
      protected function onRealmCreated(result:PopResponse, realm:LandRealmData, callback:Function) : void
      {
         if(!result.succeeded || result.data.realm_id == null)
         {
            this.shellApi.logWWW("realm created fail: " + result.toString());
            if(Boolean(callback))
            {
               callback(null,result.status);
            }
            return;
         }
         realm.id = result.data.realm_id;
         this.galaxy.addRealm(realm);
         callback(realm,result.status);
      }
      
      protected function onSceneSaved(result:PopResponse, realm:LandRealmData, callback:Function) : void
      {
         if(!result.succeeded)
         {
            this.shellApi.logWWW("scene save failed: " + result.error);
         }
         var sceneData:Object = result.data;
         if(sceneData != null)
         {
            if(sceneData.thumbnail_file_path != null)
            {
               realm.thumbURL = sceneData.thumbnail_file_path;
            }
         }
         if(Boolean(callback))
         {
            callback(result.succeeded,result.status);
         }
      }
      
      protected function onRealmDestroyed(result:PopResponse, callback:Function) : void
      {
         if(!result.succeeded)
         {
            this.shellApi.logWWW("destroy realm failed: " + result.error);
         }
         if(Boolean(callback))
         {
            callback(result.error);
         }
      }
      
      protected function onExistingRealmSaved(result:PopResponse, realm:LandRealmData, callback:Function) : void
      {
         if(!result.succeeded || !result.isValid)
         {
            this.shellApi.logWWW("realm save failed: " + result.error);
            if(Boolean(callback))
            {
               callback(null,result.error);
            }
         }
         if(result.data && result.data.realm_id)
         {
            realm.id = result.data.realm_id;
         }
         else
         {
            this.shellApi.logWWW("ERROR: no realm id");
         }
         var scenes:Dictionary = realm.getScenes();
         for(var id:int in scenes)
         {
            this.saveRealmScene(realm,id,null);
         }
         if(Boolean(callback))
         {
            callback(result.error);
         }
      }
      
      private function onShareStatusSaved(result:PopResponse) : void
      {
         if(!result.succeeded)
         {
            this.shellApi.logWWW("SHARE STATUS FAIL: " + result.toString());
            return;
         }
      }
      
      protected function onRealmLoaded(result:PopResponse, callback:Function) : void
      {
         var realmObj:Object = null;
         var realmData:LandRealmData = null;
         if(result.succeeded)
         {
            this.shellApi.logWWW("realm was loaded: " + result.data.name);
            realmObj = result.data;
            this.shellApi.logWWW(this.getObjectString(result.data));
            if(realmObj == null)
            {
               this.shellApi.logWWW("ERROR: NO REALM OBJECT");
            }
            else
            {
               realmData = this.makeRealm(realmObj,realmObj.realm_id);
               if(Boolean(callback))
               {
                  callback(realmData);
                  return;
               }
            }
         }
         else
         {
            this.shellApi.logWWW("realm load error : " + result.error);
         }
         if(Boolean(callback))
         {
            callback(null);
         }
      }
      
      protected function onGalaxyLoaded(result:PopResponse, callback:Function) : void
      {
         var galaxyObj:Object = null;
         if(!result.succeeded)
         {
            this.shellApi.logWWW("galaxy load fail: " + result.error);
            this.galaxy.clearAllRealms();
         }
         else
         {
            galaxyObj = result.data.realms;
            if(galaxyObj == null)
            {
               if(Boolean(callback))
               {
                  callback("error: no realms returned.");
               }
               return;
            }
            this.galaxy.clearAllRealms();
            shellApi.logWWW(this.getObjectString(galaxyObj));
            this.createGalaxyFromObject(galaxyObj);
         }
         if(Boolean(callback))
         {
            callback(result.error);
         }
      }
      
      protected function onRealmVisited(result:PopResponse) : void
      {
         this.shellApi.logWWW("visted realm: " + result.toString());
      }
      
      protected function onSceneVisited(result:PopResponse) : void
      {
         this.shellApi.logWWW("visit scene: " + result.toString());
      }
   }
}

