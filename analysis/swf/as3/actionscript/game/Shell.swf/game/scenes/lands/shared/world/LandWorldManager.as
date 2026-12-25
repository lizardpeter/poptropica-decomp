package game.scenes.lands.shared.world
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Spatial;
   import engine.group.Group;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.LandClock;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.Location;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.systems.RaceSystem;
   import game.scenes.lands.shared.tileLib.classes.LandEncoder;
   
   public class LandWorldManager
   {
      
      private const AD_FREQUENCY:uint = 3;
      
      public var clock:LandClock;
      
      public var worldSource:WorldDataSource;
      
      private var _galaxy:LandGalaxy;
      
      protected var likedRealms:Array;
      
      public function LandWorldManager()
      {
         super();
         this._galaxy = new LandGalaxy();
      }
      
      public function get galaxy() : LandGalaxy
      {
         return this._galaxy;
      }
      
      public function get loadSource() : String
      {
         return this._galaxy.loadSource;
      }
      
      public function get curRealm() : LandRealmData
      {
         return this._galaxy.curRealm;
      }
      
      public function getCurBiome() : String
      {
         return this.curRealm.biome;
      }
      
      public function get curRealmSeed() : uint
      {
         return this.curRealm.seed;
      }
      
      public function get curSceneData() : LandSceneData
      {
         return this.curRealm.curSceneData;
      }
      
      public function get curLoc() : Location
      {
         return this.curRealm.curLoc;
      }
      
      public function get publicMode() : Boolean
      {
         return this.galaxy.isPublicGalaxy;
      }
      
      public function createNewLocalWorld(biome:String) : void
      {
         this.useLocalSource();
         this.galaxy.clearAllRealms();
         var realm:LandRealmData = this._galaxy.createNewRealm(0,biome);
         realm.id = 1;
         this._galaxy.setCurRealm(realm);
      }
      
      public function tryCachedLoad(landGroup:LandGroup) : Boolean
      {
         var raceSys:RaceSystem = null;
         var cacheObj:Object = landGroup.shellApi.getUserField("realmsCache",landGroup.shellApi.island);
         if(cacheObj == null)
         {
            return false;
         }
         if(cacheObj.race_active)
         {
            raceSys = landGroup.addSystem(new RaceSystem(),2) as RaceSystem;
            raceSys.currentTime = cacheObj.race_time;
         }
         landGroup.gameData.clock.setStartTime(cacheObj.worldTime);
         if(cacheObj.realmSource == "remote")
         {
            this.galaxy.isPublicGalaxy = cacheObj.isPublicGalaxy;
            if(this.galaxy.isPublicGalaxy)
            {
               this.usePublicSource(landGroup.shellApi);
            }
            else
            {
               this.useRemoteSource(landGroup.shellApi);
            }
         }
         else
         {
            this.useLocalSource();
         }
         if(cacheObj.likedRealms != null)
         {
            this.likedRealms = cacheObj.likedRealms;
         }
         this.worldSource.restoreFromXml(XML(cacheObj.cachedWorld),this.galaxy);
         var player:Entity = landGroup.getPlayer();
         (player.get(Life) as Life).setCurrentLife(cacheObj.playerLife);
         var playerPos:Location = this.galaxy.curRealm.playerPosition;
         if(landGroup.shellApi.profileManager.active.lastDirection == "right")
         {
            if(cacheObj.exitedRight)
            {
               playerPos.x = 30;
               this.galaxy.curRealm.moveRight();
            }
         }
         else if(!cacheObj.exitedRight)
         {
            playerPos.x = landGroup.sceneBounds.width - 30;
            this.galaxy.curRealm.moveLeft();
         }
         var monsterXML:XML = cacheObj.monsterXML;
         if(monsterXML != null)
         {
            landGroup.sceneBuilder.monsterBuilder.loadMultiSceneMonsters(monsterXML,playerPos.x,playerPos.y);
         }
         landGroup.ready.addOnce(this.completeCacheLoad);
         return true;
      }
      
      private function completeCacheLoad(group:Group) : void
      {
         var landGroup:LandGroup = group as LandGroup;
         var cacheObj:Object = landGroup.shellApi.getUserField("realmsCache",landGroup.shellApi.island);
         var uiGroup:LandUIGroup = landGroup.getUIGroup();
         uiGroup.getQuickBar().restoreQuickBar(landGroup,cacheObj);
         uiGroup.uiMode = cacheObj.uiMode;
         landGroup.shellApi.profileManager.active.setUserField("realmsCache",null,landGroup.shellApi.island);
      }
      
      public function cacheLandState(landGroup:LandGroup, usedRightDoor:Boolean) : void
      {
         var cacheObj:Object = {};
         cacheObj.exitedRight = usedRightDoor;
         var player:Entity = landGroup.getPlayer();
         cacheObj.playerLife = int((player.get(Life) as Life).curLife);
         var raceSys:RaceSystem = landGroup.getSystem(RaceSystem) as RaceSystem;
         if(raceSys != null && raceSys.isRunning)
         {
            cacheObj.race_active = true;
            cacheObj.race_time = raceSys.currentTime;
         }
         cacheObj.curBiome = this.getCurBiome();
         cacheObj.sceneSeed = landGroup.gameData.worldRandoms.sceneSeed;
         cacheObj.perlinOffsetX = landGroup.gameData.worldRandoms.perlinOffset.x;
         cacheObj.curSeed = landGroup.gameData.worldRandoms.seed;
         cacheObj.worldTime = landGroup.gameData.clock.getDayPercent();
         if(this.likedRealms != null)
         {
            cacheObj.likedRealms = this.likedRealms;
         }
         var sp:Spatial = player.get(Spatial) as Spatial;
         this.savePlayerPosition(sp.x,sp.y);
         var uiGroup:LandUIGroup = landGroup.getUIGroup();
         cacheObj.uiMode = uiGroup.uiMode;
         uiGroup.getQuickBar().cacheQuickBarState(cacheObj);
         cacheObj.monsterXML = landGroup.sceneBuilder.monsterBuilder.getMultiSceneMonsterXML();
         cacheObj.realmSource = this.loadSource;
         cacheObj.cachedWorld = this.worldSource.getWorldXml(this.galaxy,this.clock.getDayPercent());
         cacheObj.isPublicGalaxy = this.galaxy.isPublicGalaxy;
         landGroup.shellApi.setUserField("realmsCache",cacheObj,landGroup.shellApi.island);
      }
      
      public function tryLoadCurScene(sceneX:int, sceneY:int, callback:*) : Boolean
      {
         return this.worldSource.tryLoadScene(this.curRealm,sceneX,sceneY,callback);
      }
      
      public function useLocalSource() : void
      {
         if(this.worldSource is FileWorldSource)
         {
            return;
         }
         this.galaxy.loadSource = "local";
         this.worldSource = new FileWorldSource(this.galaxy);
      }
      
      public function setWorldSource(source:WorldDataSource) : void
      {
         this.worldSource = source;
      }
      
      public function usePendingSource(shell:ShellApi) : void
      {
         if(this.worldSource is PendingWorldSource)
         {
            return;
         }
         this.worldSource = new PendingWorldSource(shell,this.galaxy);
      }
      
      public function usePublicSource(shell:ShellApi) : void
      {
         if(this.worldSource is PublicWorldSource)
         {
            return;
         }
         this.worldSource = new PublicWorldSource(shell,this.galaxy);
      }
      
      public function useRemoteSource(shell:ShellApi) : void
      {
         if(!this.publicMode && this.worldSource is RemoteWorldSource)
         {
            return;
         }
         this.worldSource = new RemoteWorldSource(shell,this.galaxy);
      }
      
      public function loadDatabaseGalaxy(shell:ShellApi, onLoaded:Function) : void
      {
         this.useRemoteSource(shell);
         this.worldSource.loadGalaxy(onLoaded);
      }
      
      public function destroyRealm(realm:LandRealmData, callback:Function) : void
      {
         this.worldSource.destroyRealm(realm,callback);
      }
      
      public function loadServerFile(landGroup:LandGroup, worldPath:String, onLoaded:Function = null) : void
      {
         this.useLocalSource();
         this.worldSource.loadServerGalaxy(landGroup.shellApi,worldPath,onLoaded);
      }
      
      public function loadLocalWorld(onLoaded:Function = null) : void
      {
         this.useLocalSource();
         this.worldSource.loadGalaxy(onLoaded);
      }
      
      public function hasLikedRealm(id:int) : Boolean
      {
         var i:int = 0;
         if(this.likedRealms == null)
         {
            return false;
         }
         for(i = this.likedRealms.length - 1; i >= 0; )
         {
            if(this.likedRealms[i] == id)
            {
               return true;
            }
            i--;
         }
         return false;
      }
      
      public function markLikedRealm(realm:LandRealmData) : void
      {
         if(this.likedRealms == null)
         {
            this.likedRealms = [];
         }
         this.likedRealms.push(realm.id);
      }
      
      public function saveLocalWorld(gameData:LandGameData, onSaved:Function = null) : XML
      {
         var fileSource:FileWorldSource = this.worldSource as FileWorldSource;
         if(fileSource == null)
         {
            fileSource = new FileWorldSource(this._galaxy);
            this.worldSource = fileSource;
         }
         return fileSource.saveWorldToDisk(this.galaxy,this.clock.getDayPercent(),onSaved);
      }
      
      public function createStartingRealm() : LandRealmData
      {
         return this._galaxy.createNewRealm();
      }
      
      public function getWorldEncoding() : XML
      {
         return new LandEncoder().encodeWorld(this.galaxy,this.clock.getDayPercent());
      }
      
      public function moveLeft() : void
      {
         this.curRealm.moveLeft();
      }
      
      public function moveRight() : void
      {
         this.curRealm.moveRight();
      }
      
      public function setLocation(sceneX:int, sceneY:int) : void
      {
         this.curRealm.setCurLocation(sceneX,sceneY);
      }
      
      public function getRealms() : Vector.<LandRealmData>
      {
         return this._galaxy.getRealms();
      }
      
      public function cacheCurScene(landGroup:LandGroup) : void
      {
         this.curRealm.cacheCurScene(landGroup.gameData);
      }
      
      public function savePlayerPosition(playerX:int, playerY:int) : void
      {
         if(this.curRealm)
         {
            this.curRealm.playerPosition.setTo(playerX,playerY);
         }
      }
      
      public function respawnPlayer(player:Entity) : void
      {
         var loc:Location = this.curRealm.playerPosition;
         var pSpatial:Spatial = player.get(Spatial) as Spatial;
         pSpatial.x = loc.x;
         pSpatial.y = loc.y;
      }
      
      public function resetPlayerPosition(player:Entity) : void
      {
         var pos:Location = this._galaxy.curRealm.playerPosition;
         var pSpatial:Spatial = player.get(Spatial) as Spatial;
         pSpatial.x = pos.x;
         pSpatial.y = pos.y;
      }
      
      public function visitRealm(realm:LandRealmData) : void
      {
         this._galaxy.setCurRealm(realm);
         this.worldSource.visitRealm(realm);
      }
      
      public function isLandingScene() : Boolean
      {
         return this._galaxy.isLandingScene();
      }
      
      public function shouldShowAdScene(isRightDoor:Boolean) : Boolean
      {
         var landingScene:int = this._galaxy.landingScene;
         var deltaX:int = this.curLoc.x - landingScene;
         if(deltaX == 0)
         {
            return true;
         }
         if(deltaX < 0)
         {
            if(isRightDoor)
            {
               deltaX++;
            }
         }
         else if(!isRightDoor)
         {
            deltaX--;
         }
         if(deltaX % 3 == 0)
         {
            return true;
         }
         return false;
      }
   }
}

