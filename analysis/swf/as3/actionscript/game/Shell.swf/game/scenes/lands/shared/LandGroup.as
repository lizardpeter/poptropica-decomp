package game.scenes.lands.shared
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.poptropica.AppConfig;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.systems.CameraSystem;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.JPEGEncoderOptions;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import flash.system.Security;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.MovieClipHit;
   import game.components.scene.SceneInteraction;
   import game.data.TimedEvent;
   import game.data.profile.ProfileData;
   import game.managers.ads.AdManagerBrowser;
   import game.nodes.entity.character.CharacterMotionControlNode;
   import game.proxy.ITrackingManager;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.CollisionGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.adMixed1.AdMixed1;
   import game.scenes.lands.shared.classes.CollectibleResource;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.LandInventory;
   import game.scenes.lands.shared.classes.LandServerGateway;
   import game.scenes.lands.shared.classes.ObjectIconPair;
   import game.scenes.lands.shared.classes.ResourceType;
   import game.scenes.lands.shared.classes.SaveAndLoadFile;
   import game.scenes.lands.shared.classes.SceneBuilder;
   import game.scenes.lands.shared.classes.SkyRenderer;
   import game.scenes.lands.shared.classes.TileBitmapHits;
   import game.scenes.lands.shared.components.HitTileComponent;
   import game.scenes.lands.shared.components.LandCollectible;
   import game.scenes.lands.shared.components.LandGameComponent;
   import game.scenes.lands.shared.components.LandHiliteComponent;
   import game.scenes.lands.shared.components.LandInteraction;
   import game.scenes.lands.shared.components.LandWeatherCollider;
   import game.scenes.lands.shared.components.Life;
   import game.scenes.lands.shared.components.LightningTarget;
   import game.scenes.lands.shared.components.SharedToolTip;
   import game.scenes.lands.shared.components.SpawnerComponent;
   import game.scenes.lands.shared.components.TileBlaster;
   import game.scenes.lands.shared.components.TimedTileList;
   import game.scenes.lands.shared.components.TriggerEvent;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.monsters.MonsterBuilder;
   import game.scenes.lands.shared.monsters.components.LandMonster;
   import game.scenes.lands.shared.monsters.systems.MonsterFollowSystem;
   import game.scenes.lands.shared.monsters.systems.MonsterSpawnSystem;
   import game.scenes.lands.shared.monsters.systems.MonsterUpdateSystem;
   import game.scenes.lands.shared.monsters.systems.MonsterWanderSystem;
   import game.scenes.lands.shared.monsters.systems.SpiderSystem;
   import game.scenes.lands.shared.plugins.RealmsAdPlugin;
   import game.scenes.lands.shared.popups.worldManagementPopup.WorldManagementPopup;
   import game.scenes.lands.shared.systems.BarSystem;
   import game.scenes.lands.shared.systems.BlastTileSystem;
   import game.scenes.lands.shared.systems.DecalDropSystem;
   import game.scenes.lands.shared.systems.FocusTileSystem;
   import game.scenes.lands.shared.systems.InputManagerSystem;
   import game.scenes.lands.shared.systems.LandCollectibleSystem;
   import game.scenes.lands.shared.systems.LandEditSystem;
   import game.scenes.lands.shared.systems.LandHazardSystem;
   import game.scenes.lands.shared.systems.LandHitSystem;
   import game.scenes.lands.shared.systems.LandInteractionSystem;
   import game.scenes.lands.shared.systems.LifeSystem;
   import game.scenes.lands.shared.systems.LightningStrikeSystem;
   import game.scenes.lands.shared.systems.LightningTargetSystem;
   import game.scenes.lands.shared.systems.SimpleWaveSystem;
   import game.scenes.lands.shared.systems.SpecialTilesSystem;
   import game.scenes.lands.shared.systems.TimedTileSystem;
   import game.scenes.lands.shared.systems.weather.RealmsWeatherSystem;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.LandAssetLoader;
   import game.scenes.lands.shared.tileLib.classes.LandProgress;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.classes.WorldRandoms;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.parsers.LandParser;
   import game.scenes.lands.shared.tileLib.parsers.MonsterParser;
   import game.scenes.lands.shared.tileLib.parsers.TileParser;
   import game.scenes.lands.shared.tileLib.templates.TemplateRegister;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   import game.scenes.lands.shared.ui.FadeText;
   import game.scenes.lands.shared.util.LandUtils;
   import game.scenes.lands.shared.world.LandRealmData;
   import game.scenes.lands.shared.world.LandWorldManager;
   import game.scenes.lands.shared.world.RealmBiomeData;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.scenes.virusHunter.heart.systems.ColorBlinkSystem;
   import game.scenes.virusHunter.joesCondo.util.SimpleUtils;
   import game.systems.hit.MovieClipHitSystem;
   import game.ui.hud.Hud;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class LandGroup extends Group
   {
      
      public static const CAMPAIGN:String = "Realms";
      
      private const SNAPSHOT_SIZE:int = 800;
      
      private const THUMBNAIL_SIZE:int = 150;
      
      private const GAME_SAVE_RATE:uint = 30000;
      
      private const TELEPORT_SOUND:String = "event_06.mp3";
      
      private const UI_GROUP:String = "landUIGroup";
      
      public var DEFAULT_GRAVITY:Number;
      
      private var _curScene:PlatformerGameScene;
      
      private var _sceneBuilder:SceneBuilder;
      
      private var gateway:LandServerGateway;
      
      private var _gameEntity:Entity;
      
      private var _gameData:LandGameData;
      
      private var _worldMgr:LandWorldManager;
      
      private var _loadBiome:String = "grass";
      
      private var _assetLoader:LandAssetLoader;
      
      private var leftDoor:Entity;
      
      private var rightDoor:Entity;
      
      private var player:Entity;
      
      private var lastTick:uint;
      
      private var lastGameSave:uint;
      
      private var offscreenTilePadding:int = 40;
      
      private var uiGroup:LandUIGroup;
      
      private var _skyRenderer:SkyRenderer;
      
      public var onBiomeChanged:Signal;
      
      public var onLeaveScene:Signal;
      
      private var plugins:Vector.<RealmsAdPlugin>;
      
      private var biomePlaying:String = "";
      
      public function LandGroup(scene:PlatformerGameScene)
      {
         super();
         this.id = "landGroup";
         this._curScene = scene;
         this.onLeaveScene = new Signal();
         this.onBiomeChanged = new Signal();
         this.DEFAULT_GRAVITY = MotionUtils.GRAVITY;
      }
      
      public function get curScene() : PlatformerGameScene
      {
         return this._curScene;
      }
      
      public function get sceneBuilder() : SceneBuilder
      {
         return this._sceneBuilder;
      }
      
      public function get gameEntity() : Entity
      {
         return this._gameEntity;
      }
      
      final public function get gameData() : LandGameData
      {
         return this._gameData;
      }
      
      public function get worldMgr() : LandWorldManager
      {
         return this._worldMgr;
      }
      
      public function get loadBiome() : String
      {
         return this._loadBiome;
      }
      
      public function set loadBiome(s:String) : void
      {
         this._loadBiome = s;
      }
      
      public function get assetLoader() : LandAssetLoader
      {
         return this._assetLoader;
      }
      
      public function get skyRenderer() : SkyRenderer
      {
         return this._skyRenderer;
      }
      
      public function getPlugins() : Vector.<RealmsAdPlugin>
      {
         return this.plugins;
      }
      
      public function init(onInitComplete:Function = null, pluginList:Vector.<RealmsAdPlugin> = null) : void
      {
         this.plugins = pluginList;
         var sys:LandCollectibleSystem = new LandCollectibleSystem(this);
         sys.onCollected.add(this.onLandCollect);
         this.addSystem(new InputManagerSystem(),1);
         this.addSystem(new MovieClipHitSystem(),2);
         this.addSystem(sys,3);
         this.addSystem(new SimpleWaveSystem(),2);
         this.addSystem(new BlastTileSystem(this._curScene.hitContainer),2);
         this._worldMgr = new LandWorldManager();
         this.player = this.parent.getEntityById("player");
         this.createGameEntity();
         this.initTileLayers();
         this.initBackdrop();
         super.shellApi.loadFiles([this.islandDataURL + "monsters.xml",this.islandDataURL + "tiles.xml",this.islandDataURL + "templates.xml"],Command.create(this.dataFilesLoaded,onInitComplete));
         player.add(new MovieClipHit("player"),MovieClipHit);
         var life:Life = new Life(100,2.5);
         player.add(life,Life);
         player.add(new ColorBlink(8912896,0.43,0.5),ColorBlink);
         player.add(new HitTileComponent(),HitTileComponent);
         (player.get(Sleep) as Sleep).sleeping = true;
         player.add(new LandWeatherCollider(),LandWeatherCollider);
         this.gateway = new LandServerGateway(this.shellApi);
         Hud(super.getGroupById("hud")).hideButton("Save");
      }
      
      public function playLocally(biome:String = null) : void
      {
         if(biome != null)
         {
            this.worldMgr.createNewLocalWorld(biome);
         }
         else
         {
            this.worldMgr.createNewLocalWorld(this._loadBiome);
         }
         this.visitCurRealm();
      }
      
      public function loadFromDatabase() : void
      {
         Security.loadPolicyFile("https://s3.amazonaws.com/poptropica-realms-thumbnails/crossdomain.xml");
         this.worldMgr.loadDatabaseGalaxy(this.shellApi,this.onDatabaseLoad);
      }
      
      public function loadServerWorld(worldFile:String, absolutePath:Boolean = false) : void
      {
         if(!absolutePath)
         {
            this.worldMgr.loadServerFile(this,this.sceneDataURL + worldFile,this.onGalaxyLoaded);
         }
         else
         {
            this.worldMgr.loadServerFile(this,worldFile,this.onGalaxyLoaded);
         }
      }
      
      private function onDatabaseLoad(error:String) : void
      {
         if(error || this.worldMgr.curRealm == null)
         {
            this.worldMgr.worldSource.loadServerGalaxy(this.shellApi,this.sceneDataURL + "start_world.xml",this.onGalaxyLoaded);
         }
         else
         {
            this.onGalaxyLoaded();
         }
      }
      
      public function loadCurBiome() : void
      {
         this.pauseGame();
         super.shellApi.loadFile(this.islandDataURL + "biomes/" + this.loadBiome + ".xml",this.biomeDataLoaded);
      }
      
      private function dataFilesLoaded(onInitComplete:Function) : void
      {
         var plugin:RealmsAdPlugin = null;
         var ui_swf:String = null;
         var i:int = 0;
         this.initGameInventory();
         if(this._assetLoader == null)
         {
            this._assetLoader = new LandAssetLoader(this.shellApi,this.shellApi.assetPrefix + "scenes/lands/",this.gameData);
         }
         var xml:XML = this.shellApi.getFile(this.islandDataURL + "tiles.xml",true);
         new TileParser(this.gameData).parse(xml);
         var monsterBuilder:MonsterBuilder = new MonsterBuilder(this,this.getGroupById("characterGroup") as CharacterGroup);
         xml = this.shellApi.getFile(this.islandDataURL + "monsters.xml",true);
         if(xml)
         {
            new MonsterParser().parse(xml,monsterBuilder);
         }
         var templateRegister:TemplateRegister = new TemplateRegister();
         xml = this.shellApi.getFile(this.islandDataURL + "templates.xml",true);
         if(xml)
         {
            templateRegister.parseRegistry(xml,(this.gameData.tileSets["decal"] as TileSet).typesByCode,assetLoader);
         }
         this._sceneBuilder = new SceneBuilder(this,this.landGenerated,monsterBuilder,templateRegister);
         var uiGroup:LandUIGroup = this.uiGroup = new LandUIGroup(this,this._curScene);
         uiGroup.id = "landUIGroup";
         this.addChildGroup(uiGroup);
         uiGroup.ready.addOnce(Command.create(this.onUIGroupReady,onInitComplete));
         if(this.plugins != null)
         {
            ui_swf = "land_ui.swf";
            for(i = this.plugins.length - 1; i >= 0; )
            {
               plugin = this.plugins[i];
               plugin.init(this);
               if(plugin.uiFileName != null)
               {
                  ui_swf = this.plugins[i].uiFileName;
               }
               i--;
            }
            uiGroup.init(this.gameData,ui_swf);
         }
         else
         {
            uiGroup.init(this.gameData,"land_ui.swf");
         }
      }
      
      private function onUIGroupReady(group:Group, onInitComplete:Function) : void
      {
         var tryBiome:String = null;
         this.uiGroup.onUIModeChanged.add(this.onUIModeChanged);
         var cachedLoad:Boolean = this._worldMgr.tryCachedLoad(this);
         if(cachedLoad)
         {
            if(this.worldMgr.galaxy.isPublicGalaxy)
            {
               this.uiGroup.setPublicMode();
            }
            else
            {
               this.uiGroup.setPrivateMode();
            }
            tryBiome = this._worldMgr.getCurBiome();
            if(tryBiome != null && tryBiome != "")
            {
               this.loadBiome = tryBiome;
            }
            this.loadCurBiome();
         }
         if(Boolean(onInitComplete))
         {
            onInitComplete(cachedLoad);
         }
      }
      
      private function initGameInventory() : void
      {
         var collectible:CollectibleResource = null;
         this._gameData.inventory = new LandInventory();
         var resourceTypes:Dictionary = this._gameData.inventory.getResources();
         var fileList:Array = [];
         for each(var type:ResourceType in resourceTypes)
         {
            collectible = type as CollectibleResource;
            if(collectible != null)
            {
               if(collectible.useBitmap && collectible.swf != null)
               {
                  fileList.push(this.sharedAssetURL + collectible.swf);
               }
            }
         }
         if(fileList.length > 0)
         {
            this.shellApi.loadFiles(fileList,this.collectibleAssetsLoaded);
         }
         else
         {
            this.collectibleAssetsLoaded();
         }
         this.gateway.loadUserVars(this.onUserVarsLoaded);
      }
      
      private function onUserVarsLoaded(savedData:Object, error:String) : void
      {
         this.shellApi.logWWW("USER VARS LOADED...");
         if(savedData.poptanium)
         {
            this.gameData.inventory.addResource("poptanium",savedData.poptanium);
         }
         else
         {
            this.shellApi.logWWW("No poptanium loaded from server.");
         }
         if(savedData.experience)
         {
            this.gameData.progress.recalculateLevel(savedData.experience);
            this.gameData.inventory.addResource("experience",savedData.experience);
         }
         else
         {
            this.shellApi.logWWW("No experience loaded from server.");
         }
         this.gameData.progress.onLevelUp.add(this.onLevelUp);
         this.gameData.inventory.onUpdate.add(this.onInventoryChanged);
      }
      
      private function collectibleAssetsLoaded() : void
      {
         var clip:MovieClip = null;
         var collectible:CollectibleResource = null;
         var types:Dictionary = this._gameData.inventory.getResources();
         for each(var type:ResourceType in types)
         {
            collectible = type as CollectibleResource;
            if(collectible != null)
            {
               if(collectible.useBitmap && collectible.swf != null)
               {
                  clip = this.shellApi.getFile(this.sharedAssetURL + collectible.swf);
                  if(clip)
                  {
                     collectible.bitmap = LandUtils.prepareBitmap(clip,clip.width,clip.height);
                  }
               }
            }
         }
      }
      
      protected function biomeDataLoaded(biomeXML:XML) : void
      {
         var screenRect:Rectangle = null;
         var tileBounds:Rectangle = null;
         var parser:LandParser = null;
         var biomeData:RealmBiomeData = null;
         if(biomeXML != null)
         {
            screenRect = this._curScene.sceneData.cameraLimits;
            tileBounds = new Rectangle(0,0,screenRect.width + 2 * this.offscreenTilePadding,screenRect.height + this.offscreenTilePadding / 2);
            parser = new LandParser(tileBounds,this._gameData);
            parser.parseBiome(biomeXML,this.loadBiome);
            biomeData = this.gameData.biomeData;
            this.skyRenderer.setSkyColors(biomeData.topSkyColors,biomeData.bottomSkyColors);
            if(!isNaN(biomeData.gravity) && biomeData.gravity != MotionUtils.GRAVITY)
            {
               this.setSceneGravity(biomeData.gravity);
            }
            else if(this.DEFAULT_GRAVITY != MotionUtils.GRAVITY)
            {
               this.setSceneGravity(this.DEFAULT_GRAVITY);
            }
            this.gameData.tileSwapper.swapTiles(this.loadBiome);
            this._assetLoader.loadTileFiles(this.biomeAssetsLoaded);
         }
         else
         {
            this.uiGroup.showDialog("Oops! Biome data not found.");
         }
      }
      
      protected function biomeAssetsLoaded() : void
      {
         var fgLayer:TileLayer = this.gameData.getFGLayer();
         var terrainMap:TileMap = fgLayer.findBiggestTiles();
         this._sceneBuilder.setBaseMap(terrainMap);
         this._gameData.worldRandoms.setMapSize(terrainMap.rows,terrainMap.cols);
         this.worldMgr.resetPlayerPosition(this.player);
         var firstLoad:Boolean = !this._curScene.isReady;
         if(firstLoad == false)
         {
            this.onBiomeChanged.dispatch();
         }
         this._gameData.worldRandoms.seed = this.worldMgr.curRealmSeed;
         this._gameData.worldRandoms.refreshMaps();
         this._skyRenderer.init(this._gameData.worldRandoms.randMap);
         this.lastTick = getTimer();
         this.worldMgr.worldSource.visitRealm(this.worldMgr.curRealm);
         if(firstLoad)
         {
            this.runFirstLoad();
         }
         else
         {
            this._sceneBuilder.buildCurScene();
            this.uiGroup.resume();
         }
      }
      
      private function runFirstLoad() : void
      {
         this.initDoors();
         if(this._skyRenderer)
         {
            this.systemManager.updateComplete.add(this.gameUpdateLoop);
         }
         var tileBlaster:TileBlaster = this.gameEntity.get(TileBlaster);
         tileBlaster.onTileBlasted.add(this.onTileBlasted);
         this.gameEntity.add(new LandInteraction());
         var sys:LifeSystem = new LifeSystem();
         sys.onEntityDied.add(this.onEntityDied);
         this.addSystem(sys,3);
         this.addSystem(new LightningTargetSystem(this.uiGroup.inputManager),2);
         this.addSystem(new ColorBlinkSystem(),2);
         this.addSystem(new RealmsWeatherSystem(),2);
         this.addSystem(new DecalDropSystem(),3);
         var bgEntity:Entity = this._curScene.getEntityById("background");
         var backDisplay:DisplayObject = (bgEntity.get(Display) as Display).displayObject;
         this.addSystem(new LandEditSystem(this,backDisplay),2);
         this.addSystem(new LightningStrikeSystem(),3);
         this.addSystem(new FocusTileSystem(this.gameData.mapOffsetX),1);
         this.addSystem(new BarSystem(),3);
         this.addSystem(new LandHazardSystem(this),2);
         this.addSystem(new VariableTimelineSystem(),4);
         this.addSystem(new LandHitSystem(this.gameData.getFGLayer()),14);
         this.addSystem(new SpecialTilesSystem(),2);
         this.addSystem(new TimedTileSystem(),2);
         this.addSystem(new SpiderSystem(this),2);
         this.addSystem(new LandInteractionSystem(this),2);
         this.addSystem(new MonsterWanderSystem(this),2);
         this.addSystem(new MonsterFollowSystem(this),2);
         this.addSystem(new MonsterUpdateSystem(this),2);
         var cameraSys:CameraSystem = this.getSystem(CameraSystem) as CameraSystem;
         this.addSystem(new MonsterSpawnSystem(this,cameraSys.viewport),114);
         this._sceneBuilder.buildCurScene();
         this.uiGroup.resume();
      }
      
      public function showWorldManagementScreen() : void
      {
         this.uiGroup.hideUI();
         this.saveCurrentData(false,true,false,this.onThumbSaved);
         AudioUtils.stop(this,null,"sceneSound");
         var myUrl:String = "realms_theme.mp3";
         AudioUtils.play(this,"ambient/" + myUrl,1,true,["fade","ambient"],"sceneSound");
         this.biomePlaying = "";
         AudioUtils.play(this,"effects/" + "event_06.mp3",1,false,"effects");
         this.uiGroup.zoomOut();
         SceneUtil.showHud(this._curScene,false);
         SceneUtil.lockInput(this,true);
      }
      
      private function onThumbSaved(success:Boolean, errorCode:int) : void
      {
         var popup:WorldManagementPopup = new WorldManagementPopup(this._curScene.overlayContainer);
         popup.ready.addOnce(this.onManagementReady);
         popup.popupRemoved.addOnce(this.onManagementClosed);
         super.addChildGroup(popup);
      }
      
      private function onManagementReady(popup:Popup) : void
      {
         this.pauseGame();
         SceneUtil.lockInput(this,false);
      }
      
      protected function onManagementClosed() : void
      {
         this.uiGroup.showUI();
         SceneUtil.showHud(this._curScene,true);
         if(this.worldMgr.publicMode)
         {
            this.uiGroup.setPublicMode();
         }
         else
         {
            this.uiGroup.setPrivateMode();
         }
         this.unpauseGame();
      }
      
      public function saveCurrentData(changingScene:Boolean = true, saveThumbnail:Boolean = false, showSaveIcon:Boolean = true, saveCallback:Function = null) : void
      {
         var bm:BitmapData = null;
         var pSpatial:Spatial = this.player.get(Spatial) as Spatial;
         this.worldMgr.savePlayerPosition(pSpatial.x,pSpatial.y);
         if(this.gameData.saveDataPending || saveThumbnail)
         {
            this._sceneBuilder.cacheCurScene(changingScene);
            if(saveThumbnail)
            {
               bm = this.getSceneBitmap(150,150);
               this.worldMgr.worldSource.saveSceneAndThumbnail(bm.encode(bm.rect,new JPEGEncoderOptions()),saveCallback);
            }
            else
            {
               this.worldMgr.worldSource.saveCurScene(saveCallback);
            }
            this.gameData.saveDataPending = false;
            if(showSaveIcon)
            {
               SceneUtil.createSaveIcon(this._curScene);
            }
         }
         else
         {
            this.worldMgr.worldSource.saveSceneLocation(this.worldMgr.curRealm);
         }
         this.gateway.saveResources(this.gameData.inventory.getResourceCount("poptanium"),this.gameData.inventory.getResourceCount("experience"));
      }
      
      private function onLevelUp(newLevel:int, unlocked:Vector.<ObjectIconPair>) : void
      {
         this.saveCurrentData(false,false);
      }
      
      protected function gameUpdateLoop() : void
      {
         if(this.gameEntity.sleeping || player.sleeping)
         {
            return;
         }
         var newTick:uint = uint(getTimer());
         var delta:Number = newTick - this.lastTick;
         if(newTick - this.lastTick < 15)
         {
            this._skyRenderer.redraw(this.gameData.clock,this.gameData.worldRandoms.terrainMap);
         }
         else if(newTick - this.lastGameSave > 30000)
         {
            this.lastGameSave = newTick;
            this.saveCurrentData();
         }
         this.lastTick = newTick;
         this.updateDoors();
      }
      
      private function onUIModeChanged(newMode:uint) : void
      {
         if(newMode & 2)
         {
            (this.getSystem(LightningTargetSystem) as LightningTargetSystem).unpauseSystem();
         }
         else
         {
            (this.getSystem(LightningTargetSystem) as LightningTargetSystem).pauseSystem();
         }
         if(newMode == 4 || newMode == 16 || newMode == 8)
         {
            this.leftDoor.sleeping = this.rightDoor.sleeping = true;
         }
         else
         {
            (leftDoor.get(Display) as Display).visible = (rightDoor.get(Display) as Display).visible = true;
            this.leftDoor.sleeping = this.rightDoor.sleeping = false;
         }
      }
      
      protected function onTileBlasted(tile:LandTile, type:TileType, tileMap:TileMap) : void
      {
         if(tileMap.name != "terrain")
         {
            return;
         }
         var mode:uint = this.uiGroup.uiMode;
         if(mode == 2)
         {
            if(Math.random() < 0.1)
            {
               (this.gameEntity.get(Audio) as Audio).playCurrentAction("spawn_poptanium");
               this.spawnPoptanium(-this.offscreenTilePadding + tileMap.tileSize * (tile.col + 0.5),tileMap.tileSize * (tile.row + 0.5),10);
            }
         }
         else if(mode == 32)
         {
            if(Math.random() < 0.125)
            {
               (this.gameEntity.get(Audio) as Audio).playCurrentAction("spawn_poptanium");
               this.spawnPoptanium(-this.offscreenTilePadding + tileMap.tileSize * (tile.col + 0.5),tileMap.tileSize * (tile.row + 0.5),10);
            }
         }
      }
      
      public function spawnPoptanium(x:Number, y:Number, amount:int) : void
      {
         var resource:CollectibleResource = this.gameData.inventory.getResource("poptanium") as CollectibleResource;
         var spatial:Spatial = new Spatial(x,y);
         if(amount > 10)
         {
            spatial.scale = 1 + (amount - 10) / 100;
         }
         var collectible:LandCollectible = new LandCollectible(resource,amount);
         if(resource.useBitmap)
         {
            LandUtils.makeBitmapCollectible(this,spatial,collectible,this._curScene.hitContainer);
         }
         else
         {
            this.shellApi.loadFile(this.sharedAssetURL + resource.swf,LandUtils.makeClipCollectible,this,spatial,collectible,this._curScene.hitContainer);
         }
      }
      
      private function onEntityDied(e:Entity) : void
      {
         var sp:Spatial = null;
         if(e == this.player)
         {
            this.player.sleeping = (this.player.get(Sleep) as Sleep).sleeping = true;
            this.gameEntity.sleeping = true;
            sp = player.get(Spatial) as Spatial;
            this.losePoptanium(sp.x,sp.y,50);
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(this.uiGroup.showLosePane,this.respawnDeadPlayer),true));
            super.shellApi.track("Died",null,null,"Realms");
         }
         else
         {
            e.remove(LandMonster);
            e.remove(Life);
            CharUtils.freeze(e);
            TweenUtils.globalTo(this,e.get(Display) as Display,3,{
               "alpha":0,
               "onComplete":this.removeEntity,
               "onCompleteParams":[e]
            });
         }
      }
      
      private function respawnDeadPlayer() : void
      {
         this._sceneBuilder.cacheCurScene();
         this.worldMgr.worldSource.saveCurScene();
         this.onLeaveScene.dispatch();
         var life:Life = this.player.get(Life) as Life;
         life.respawn(100);
         this.worldMgr.respawnPlayer(this.player);
         this._sceneBuilder.buildCurScene();
      }
      
      private function onLandCollect(e:Entity, collectible:LandCollectible) : void
      {
         var sp:Spatial = null;
         if(collectible.type.type == "poptanium")
         {
            sp = e.get(Spatial);
            this.collectPoptanium(sp.x,sp.y,collectible.amount,false);
         }
         else
         {
            this._gameData.inventory.collectResource(collectible.type,collectible.amount);
         }
         (this.gameEntity.get(Audio) as Audio).playCurrentAction("collect");
      }
      
      public function onInventoryChanged(resource:ResourceType) : void
      {
         this.gateway.cacheResourceType(resource);
      }
      
      public function displayFadeText(x:Number, y:Number, string:String, color:uint = 11141120, soundURL:String = "") : void
      {
         var text:FadeText = new FadeText(this.uiGroup,string,color);
         text.x = x;
         text.y = y;
         this._curScene.hitContainer.addChild(text);
         if(soundURL != "")
         {
            (this.gameEntity.get(Audio) as Audio).play(soundURL);
         }
      }
      
      public function losePoptanium(x:Number, y:Number, loseAmt:int, soundURL:String = "effects/crab_explode_01.mp3") : void
      {
         var count:int = this.gameData.inventory.getResourceCount("poptanium");
         if(count < loseAmt)
         {
            loseAmt = count;
         }
         if(loseAmt == 0)
         {
            return;
         }
         var text:FadeText = new FadeText(this.uiGroup,"-" + loseAmt.toString(),11141120);
         text.x = x;
         text.y = y;
         this._curScene.hitContainer.addChild(text);
         if(soundURL != "")
         {
            (this.gameEntity.get(Audio) as Audio).play(soundURL);
         }
         this.gameData.inventory.addResource("poptanium",-loseAmt);
      }
      
      public function collectPoptanium(x:Number, y:Number, amt:int, playSound:Boolean = true) : void
      {
         var text:FadeText = new FadeText(this.uiGroup,"+" + amt.toString());
         text.x = x;
         text.y = y;
         this._curScene.hitContainer.addChild(text);
         if(playSound)
         {
            (this.gameEntity.get(Audio) as Audio).play("effects/points_ping_01c.mp3");
         }
         this.gameData.inventory.addResource("poptanium",amt);
         if(!this.shellApi.checkEvent("got_some_poptanium"))
         {
            this.shellApi.completeEvent("got_some_poptanium");
            this.uiGroup.showHelpfulHint(1);
         }
      }
      
      private function landGenerated() : void
      {
         var eventTracker:ITrackingManager = null;
         this.tryRefreshScreen();
         this.setBiomeAmbientSound();
         this.worldMgr.worldSource.visitScene(this.worldMgr.curRealm);
         super.shellApi.track("SceneLoaded",this.loadBiome,this.worldMgr.curLoc.x,"Realms");
         if(PlatformUtils.inBrowser)
         {
            eventTracker = shellApi.trackManager;
            if(eventTracker)
            {
               eventTracker.trackPageView(shellApi.island,loadBiome);
            }
         }
         if(this.shellApi.adManager)
         {
            if(super.shellApi.adManager is AdManagerBrowser)
            {
               (super.shellApi.adManager as AdManagerBrowser).handleWrapper(!this.worldMgr.isLandingScene());
            }
         }
      }
      
      private function initDoors() : void
      {
         var sharedTip:SharedToolTip = this.uiGroup.sharedTip;
         var si:SceneInteraction = new SceneInteraction();
         this.leftDoor = SimpleUtils.makeBoxEntity(4,0,260,200,this._curScene.hitContainer).add(new Id("leftDoor"),Id);
         InteractionCreator.addToEntity(this.leftDoor,["click"]);
         this.addEntity(this.leftDoor);
         this.leftDoor.add(si,SceneInteraction);
         si.reached.add(this.doorReached);
         si.minTargetDelta.x = 50;
         sharedTip.addClipTip((this.leftDoor.get(Display) as Display).displayObject as DisplayObjectContainer,"exitLeft");
         si = new SceneInteraction();
         this.rightDoor = SimpleUtils.makeBoxEntity(this.sceneBounds.right - 4,0,260,200,this._curScene.hitContainer).add(new Id("rightDoor"),Id);
         InteractionCreator.addToEntity(this.rightDoor,["click"]);
         this.addEntity(this.rightDoor);
         this.rightDoor.add(si,SceneInteraction);
         si.reached.add(this.doorReached);
         si.minTargetDelta.x = 50;
         sharedTip.addClipTip((this.rightDoor.get(Display) as Display).displayObject as DisplayObjectContainer,"exitRight");
         this.leftDoor.managedSleep = this.rightDoor.managedSleep = true;
      }
      
      private function updateDoors() : void
      {
         var hilite:LandHiliteComponent = null;
         var ps:Spatial = this.player.get(Spatial) as Spatial;
         if(this.uiGroup.getEditContext().curEditMode == 2)
         {
            hilite = this.uiGroup.getHiliteComponent();
            if(!hilite.hiliteBox.visible)
            {
               (this.leftDoor.get(Spatial) as Spatial).y = (this.rightDoor.get(Spatial) as Spatial).y = ps.y;
            }
            (this.leftDoor.get(Display) as Display).visible = (this.rightDoor.get(Display) as Display).visible = !hilite.hiliteBox.visible;
         }
         else
         {
            (this.leftDoor.get(Spatial) as Spatial).y = (this.rightDoor.get(Spatial) as Spatial).y = ps.y;
         }
      }
      
      private function doorReached(interactor:Entity, interactedWith:Entity) : void
      {
         if(interactedWith.sleeping || this.uiGroup.isPainting())
         {
            return;
         }
         this.leftDoor.sleeping = this.rightDoor.sleeping = true;
         this._sceneBuilder.cacheCurScene(true);
         this.worldMgr.worldSource.saveCurScene();
         this.gameData.saveDataPending = false;
         if(this.worldMgr.shouldShowAdScene(interactedWith == this.rightDoor))
         {
            this.visitAdScene(interactedWith == rightDoor);
            return;
         }
         var sp:Spatial = this.player.get(Spatial) as Spatial;
         if(interactedWith == this.leftDoor)
         {
            this.worldMgr.moveLeft();
            this.worldMgr.savePlayerPosition(this.sceneBounds.right - 30,sp.y);
         }
         else
         {
            this.worldMgr.moveRight();
            this.worldMgr.savePlayerPosition(30,sp.y);
         }
         this.doSceneSwitch();
      }
      
      private function visitAdScene(rightDoor:Boolean) : void
      {
         this.gameEntity.sleeping = true;
         this.worldMgr.cacheLandState(this,rightDoor);
         if(rightDoor)
         {
            this.shellApi.loadScene(AdMixed1,40,1030,"right");
         }
         else
         {
            this.shellApi.loadScene(AdMixed1,1560,1030,"left");
         }
      }
      
      protected function initTileLayers() : void
      {
         var collisionGroup:CollisionGroup = this._curScene.getGroupById("collisionGroup") as CollisionGroup;
         var hitBitmap:BitmapData = collisionGroup.hitBitmapData;
         if(collisionGroup.hitBitmapData == null)
         {
            trace("ERROR: missing hit bitmap.");
            return;
         }
         var bgEntity:Entity = this._curScene.getEntityById("background");
         var display:Display = bgEntity.get(Display) as Display;
         var backgroundClip:DisplayObjectContainer = display.displayObject;
         var bounds:Rectangle = this._curScene.sceneData.cameraLimits;
         var bmd:BitmapData = new BitmapData(bounds.width,bounds.height,true,0);
         bmd.draw(backgroundClip);
         var bgSprite:Sprite = new Sprite();
         bgSprite.mouseChildren = false;
         bgSprite.mouseEnabled = false;
         bgSprite.transform.colorTransform = new ColorTransform(0.65,0.65,0.65);
         bgSprite.addChild(new Bitmap(bmd));
         display.displayObject = bgSprite;
         display.setContainer(backgroundClip.parent,backgroundClip.parent.getChildIndex(backgroundClip));
         backgroundClip.parent.removeChild(backgroundClip);
         var bgContext:RenderContext = new RenderContext(bmd);
         bgContext.init(-this.offscreenTilePadding,0);
         var layer:TileLayer = this.gameData.bgLayer = new TileLayer("background",bgContext);
         layer.randOffset = 3;
         bmd = new BitmapData(bounds.width,bounds.height,true,0);
         var fgBitmap:Bitmap = new Bitmap(bmd);
         fgBitmap.name = "foreground";
         var fgContext:RenderContext = new RenderContext(bmd,hitBitmap,true);
         fgContext.clone(bgContext);
         this._curScene.hitContainer.addChild(fgBitmap);
         this.gameData.fgLayer = layer = new TileLayer("foreground",fgContext);
         this.gameData.tileHits = new TileBitmapHits(hitBitmap,0.5,this.offscreenTilePadding);
      }
      
      public function getSceneBitmap(imgWidth:int, imgHeight:int) : BitmapData
      {
         var display:Display = null;
         var clip:DisplayObject = null;
         var hideEditGrid:Boolean = this.uiGroup.hasEditGrid();
         if(hideEditGrid)
         {
            this.uiGroup.hideEditGrid();
         }
         var weather:RealmsWeatherSystem = this.getSystem(RealmsWeatherSystem) as RealmsWeatherSystem;
         weather.hideWeather();
         var bm:BitmapData = new BitmapData(imgWidth,imgHeight,false,13959167);
         var mat:Matrix = new Matrix(1,0,0,1,-_curScene.hitContainer.x,-_curScene.hitContainer.y);
         mat.scale(imgWidth / this.sceneBounds.width,imgHeight / this.sceneBounds.height);
         var bdEntity:Entity = this._curScene.getEntityById("backdrop");
         if(bdEntity)
         {
            display = bdEntity.get(Display) as Display;
            if(display)
            {
               clip = display.displayObject as DisplayObject;
               clip.width = this.sceneBounds.width;
               clip.height = this.sceneBounds.height;
               clip.x = this._curScene.hitContainer.x;
               clip.y = this._curScene.hitContainer.y;
            }
         }
         bm.draw(_curScene.container,mat);
         if(hideEditGrid)
         {
            this.uiGroup.showEditGrid();
         }
         weather.showWeather();
         return bm;
      }
      
      public function snapshot() : void
      {
         var bm:BitmapData = this.getSceneBitmap(this.sceneBounds.width,this.sceneBounds.height);
         var data:ByteArray = bm.encode(bm.rect,new JPEGEncoderOptions());
         var save:SaveAndLoadFile = new SaveAndLoadFile();
         save.save(data,"land.jpg");
         bm.dispose();
      }
      
      private function initBackdrop() : void
      {
         var bdEntity:Entity = this._curScene.getEntityById("backdrop");
         if(bdEntity == null)
         {
            return;
         }
         var display:Display = bdEntity.get(Display) as Display;
         if(!display)
         {
            return;
         }
         var bm:BitmapData = display.bitmapWrapper.bitmap.bitmapData;
         this._skyRenderer = new SkyRenderer(bm);
      }
      
      public function saveDataToDisk() : void
      {
         this._sceneBuilder.cacheCurScene(true);
         var pSpatial:Spatial = this.player.get(Spatial) as Spatial;
         this.worldMgr.savePlayerPosition(pSpatial.x,pSpatial.y);
         var xmlData:XML = this.worldMgr.saveLocalWorld(this._gameData,this.onSaveComplete);
      }
      
      public function shareWorld() : void
      {
         var curTime:Number = NaN;
         var profile:ProfileData = this.shellApi.profileManager.active;
         var obj:Object = profile.getUserField("landShareInfo");
         if(obj != null)
         {
            if(obj.shareCount >= 4)
            {
               curTime = new Date().getTime();
               if(curTime - obj.shareTime <= 86400000)
               {
                  return;
               }
               obj.shareTime = curTime;
               obj.shareCount = 0;
            }
         }
         else
         {
            obj = {};
            obj.shareCount = 0;
            obj.shareTime = new Date().getTime();
         }
         obj.shareCount++;
         profile.setUserField("landShareInfo",obj);
         var hilite:LandHiliteComponent = this.uiGroup.getHiliteComponent();
         var vis:Boolean = hilite.tileGrid.visible;
         hilite.tileGrid.visible = false;
         var xmlData:XML = this.worldMgr.getWorldEncoding();
         var bm:BitmapData = this.getSceneBitmap(800,800);
         this.gateway.sendOrwellData(bm.encode(bm.rect,new JPEGEncoderOptions()),xmlData);
         bm.dispose();
         hilite.tileGrid.visible = vis;
      }
      
      private function onSaveComplete(errType:String) : void
      {
         if(errType != null && errType != "" && errType != "cancel")
         {
            this.uiGroup.showDialog("Sorry, there was an error saving your world data.");
         }
      }
      
      public function loadWorldFromDisk() : void
      {
         this.worldMgr.loadLocalWorld(this.onGalaxyLoaded);
      }
      
      private function onGalaxyLoaded(error:String = null) : void
      {
         if(error != null && error != "")
         {
            if(error == "cancel")
            {
               return;
            }
            this.uiGroup.showDialog("Oops. There was an error loading your world.");
            if(AppConfig.debug)
            {
               this.worldMgr.createNewLocalWorld(this._loadBiome);
            }
         }
         if(this.worldMgr.galaxy.isPublicGalaxy)
         {
            this.uiGroup.setPublicMode();
         }
         else
         {
            this.uiGroup.setPrivateMode();
         }
         this.visitCurRealm();
      }
      
      public function doSceneSwitch(fade:Boolean = true) : void
      {
         if(fade)
         {
            this.gameEntity.sleeping = true;
            this._curScene.screenEffects.fadeToBlack(0.5,this.continueBuild);
         }
         else
         {
            this.continueBuild();
         }
         CharacterMotionControl(this.player.get(CharacterMotionControl)).allowAutoTarget = false;
      }
      
      private function continueBuild() : void
      {
         this.onLeaveScene.dispatch();
         this._sceneBuilder.buildCurScene();
      }
      
      public function changeCurRealm(newRealm:LandRealmData) : void
      {
         this.uiGroup.zoomBase();
         this.worldMgr.visitRealm(newRealm);
         visitCurRealm();
         AudioUtils.play(this,"effects/" + "event_06.mp3",1,false,"effects");
      }
      
      public function visitCurRealm() : void
      {
         var newBiome:String = this.worldMgr.getCurBiome();
         if(!this._curScene.isReady)
         {
            this.loadBiome = newBiome;
            this.loadCurBiome();
         }
         else if(newBiome == this._loadBiome)
         {
            this._gameData.worldRandoms.seed = this.worldMgr.curRealmSeed;
            this.gameData.worldRandoms.refreshMaps();
            if(this._skyRenderer)
            {
               this._skyRenderer.init(this.gameData.worldRandoms.randMap);
            }
            this.worldMgr.resetPlayerPosition(this.player);
            this.doSceneSwitch(false);
         }
         else
         {
            this.changeBiome(newBiome);
         }
      }
      
      public function changeBiome(newBiome:String) : void
      {
         this._loadBiome = newBiome;
         this.clearBiome();
         this.loadCurBiome();
      }
      
      public function zoneEntered(zoneId:String, entityId:String) : void
      {
         if(entityId != "player")
         {
            return;
         }
         var zone:Entity = super.parent.getEntityById(zoneId);
         this.shellApi.triggerEvent((zone.get(TriggerEvent) as TriggerEvent).event,false);
      }
      
      public function pauseGame() : void
      {
         this.gameEntity.sleeping = true;
         (this.player.get(Display) as Display).isStatic = true;
         (this.player.get(Sleep) as Sleep).sleeping = true;
      }
      
      public function unpauseGame() : void
      {
         this.gameEntity.sleeping = false;
         (this.player.get(Display) as Display).isStatic = false;
         (this.player.get(Sleep) as Sleep).sleeping = false;
      }
      
      public function setSceneGravity(g:Number) : void
      {
         var node:CharacterMotionControlNode = null;
         MotionUtils.GRAVITY = g;
         var objList:NodeList = this.systemManager.getNodeList(CharacterMotionControlNode);
         node = objList.head;
         while(node)
         {
            node.charMotionControl.gravity = g;
            node = node.next;
         }
      }
      
      private function createGameEntity() : void
      {
         var gameData:LandGameData = this._gameData = new LandGameData();
         this.worldMgr.clock = gameData.clock;
         gameData.mapOffsetX = -this.offscreenTilePadding;
         gameData.progress = new LandProgress(this);
         gameData.worldRandoms = new WorldRandoms(this._worldMgr.galaxy);
         gameData.worldMgr = this.worldMgr;
         var grp:AudioGroup = this.getGroupById("audioGroup") as AudioGroup;
         var e:Entity = this._gameEntity = new Entity("landGameEntity").add(new LandGameComponent(gameData),LandGameComponent).add(new TimedTileList(),TimedTileList).add(new SpawnerComponent(),SpawnerComponent);
         grp.addAudioToEntity(e,"gameAudio");
         var target:LightningTarget = new LightningTarget(this.shellApi.backgroundContainer);
         target.enabled = false;
         this.gameEntity.add(target,LightningTarget);
         LandUtils.addLightningStrike(this.gameEntity,this.player,this._curScene.hitContainer);
         this.addEntity(e);
      }
      
      public function clearBiome() : void
      {
         this.pauseGame();
         this.uiGroup.reset();
         this.gameData.fgLayer.reset();
         this.gameData.bgLayer.reset();
         this.onLeaveScene.dispatch();
         this.gameData.tileMaps = new Dictionary();
      }
      
      public function tryRefreshScreen() : void
      {
         if(this.assetLoader.loadMapDecals(this.gameData.tileMaps,this.refreshScreen))
         {
            return;
         }
         this.refreshScreen();
      }
      
      private function refreshScreen() : void
      {
         this.gameData.fgLayer.render();
         this.gameData.bgLayer.render();
         this._skyRenderer.redraw(this.gameData.clock,this.gameData.worldRandoms.terrainMap);
         if(!this.isReady)
         {
            super.groupReady();
         }
         this.unpauseGame();
         this.leftDoor.sleeping = this.rightDoor.sleeping = false;
         this.worldMgr.resetPlayerPosition(this.player);
         this._curScene.screenEffects.fadeFromBlack(0.5);
      }
      
      public function getUIGroup() : LandUIGroup
      {
         return this.uiGroup;
      }
      
      override public function destroy() : void
      {
         this.systemManager.updateComplete.remove(this.gameUpdateLoop);
         if(this.player != null && this._worldMgr.worldSource != null)
         {
            this.saveCurrentData(false,false);
         }
         MotionUtils.GRAVITY = this.DEFAULT_GRAVITY;
         this.gameData.destroy();
         this._gameData.progress.destroy();
         this.onBiomeChanged.removeAll();
         this.onLeaveScene.removeAll();
         super.destroy();
      }
      
      public function getPoptanium(amt:int) : void
      {
         this._gameData.inventory.addResource("poptanium",amt);
      }
      
      public function getExperience(amt:int) : void
      {
         this._gameData.inventory.addResource("experience",amt);
         this._gameData.progress.recalculateAndLevelUp(this._gameData.inventory.getResourceCount("experience"));
      }
      
      public function enableEditing() : void
      {
         this.uiGroup.enableEditing();
      }
      
      public function setBiomeAmbientSound() : void
      {
         var myUrl:String = null;
         if(biomePlaying != this.worldMgr.getCurBiome())
         {
            AudioUtils.stop(this,null,"sceneSound");
            myUrl = "realms_" + this.worldMgr.getCurBiome() + ".mp3";
            AudioUtils.play(this,"ambient/" + myUrl,1,true,"music","sceneSound");
         }
         biomePlaying = this.worldMgr.getCurBiome();
      }
      
      public function getPlayer() : Entity
      {
         return this.player;
      }
      
      public function get sceneBounds() : Rectangle
      {
         return this._curScene.sceneData.cameraLimits;
      }
      
      public function get sceneDataURL() : String
      {
         return super.shellApi.dataPrefix + this._curScene.groupPrefix;
      }
      
      public function get templateDataURL() : String
      {
         return this.islandDataURL + "templates/";
      }
      
      public function get islandDataURL() : String
      {
         return super.shellApi.dataPrefix + "scenes/lands/";
      }
      
      public function get pluginAssetURL() : String
      {
         return super.shellApi.assetPrefix + "scenes/lands/plugins/";
      }
      
      public function get sharedAssetURL() : String
      {
         return super.shellApi.assetPrefix + "scenes/lands/shared/";
      }
   }
}

