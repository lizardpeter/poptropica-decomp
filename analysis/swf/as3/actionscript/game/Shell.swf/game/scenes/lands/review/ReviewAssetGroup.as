package game.scenes.lands.review
{
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.LandAssetLoader;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.classes.WorldRandoms;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.parsers.LandParser;
   import game.scenes.lands.shared.tileLib.parsers.TileParser;
   import game.scenes.lands.shared.tileLib.templates.TemplateRegister;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.world.LandWorldManager;
   import game.scenes.lands.shared.world.PendingWorldSource;
   import org.osflash.signals.Signal;
   
   public class ReviewAssetGroup extends Group
   {
      
      public const BITMAP_SIZE:int = 2800;
      
      private var curScene:Scene;
      
      private var _loadBiome:String = "";
      
      public var onBiomeChanged:Signal;
      
      public var onGalaxyLoaded:Signal;
      
      private var _sceneBitmapData:BitmapData;
      
      private var _gameData:LandGameData;
      
      private var _worldMgr:LandWorldManager;
      
      private var _assetLoader:LandAssetLoader;
      
      private var realmDisplay:RealmPainter;
      
      private var offscreenTilePadding:int = 40;
      
      public function ReviewAssetGroup(scene:Scene)
      {
         super();
         this.curScene = scene;
         this.onBiomeChanged = new Signal();
         this.onGalaxyLoaded = new Signal(Boolean);
      }
      
      public function get loadBiome() : String
      {
         return this._loadBiome;
      }
      
      public function get sceneBitmapData() : BitmapData
      {
         return this._sceneBitmapData;
      }
      
      public function get gameData() : LandGameData
      {
         return this._gameData;
      }
      
      public function get worldMgr() : LandWorldManager
      {
         return this._worldMgr;
      }
      
      public function get assetLoader() : LandAssetLoader
      {
         return this._assetLoader;
      }
      
      public function init(onInitComplete:Function = null) : void
      {
         this._worldMgr = new LandWorldManager();
         this.initGameData();
         this.initTileLayers();
         super.shellApi.loadFiles([this.islandDataURL + "monsters.xml",this.islandDataURL + "tiles.xml",this.islandDataURL + "templates.xml"],Command.create(this.dataFilesLoaded,onInitComplete));
      }
      
      private function dataFilesLoaded(onInitComplete:Function) : void
      {
         if(this._assetLoader == null)
         {
            this._assetLoader = new LandAssetLoader(this.shellApi,this.shellApi.assetPrefix + "scenes/lands/",this.gameData);
         }
         var xml:XML = this.shellApi.getFile(this.islandDataURL + "tiles.xml",true);
         new TileParser(this.gameData).parse(xml);
         var register:TemplateRegister = new TemplateRegister();
         xml = this.shellApi.getFile(this.islandDataURL + "templates.xml",true);
         if(xml)
         {
            register.parseRegistry(xml,(this.gameData.tileSets["decal"] as TileSet).typesByCode,assetLoader);
         }
         this.groupReady();
      }
      
      public function loadCurBiome() : void
      {
         super.shellApi.loadFile(this.islandDataURL + "biomes/" + this._loadBiome + ".xml",this.biomeDataLoaded);
      }
      
      protected function biomeDataLoaded(biomeXML:XML) : void
      {
         if(biomeXML == null)
         {
            return;
         }
         var screenRect:Rectangle = this.curScene.sceneData.cameraLimits;
         var tileBounds:Rectangle = new Rectangle(0,0,screenRect.width + 2 * this.offscreenTilePadding,screenRect.height + this.offscreenTilePadding / 2);
         var parser:LandParser = new LandParser(tileBounds,this._gameData);
         parser.parseBiome(biomeXML,this._loadBiome);
         this.gameData.tileSwapper.swapTiles(this._loadBiome);
         this._assetLoader.loadTileFiles(this.biomeAssetsLoaded);
      }
      
      protected function biomeAssetsLoaded() : void
      {
         var fgLayer:TileLayer = this.gameData.getFGLayer();
         var terrainMap:TileMap = fgLayer.findBiggestTiles();
         this._gameData.worldRandoms.setMapSize(terrainMap.rows,terrainMap.cols);
         this._gameData.worldRandoms.seed = this.worldMgr.curRealmSeed;
         this._gameData.worldRandoms.refreshMaps();
         this.onBiomeChanged.dispatch();
      }
      
      public function loadLocalWorld() : void
      {
         this.worldMgr.loadLocalWorld(this._onGalaxyLoaded);
      }
      
      public function loadPendingWorlds() : void
      {
         var pending:PendingWorldSource = new PendingWorldSource(this.shellApi,this.worldMgr.galaxy);
         this.worldMgr.setWorldSource(pending);
         pending.loadPendingRealms(this._onGalaxyLoaded);
      }
      
      public function reloadPendingWorlds() : void
      {
         var pending:PendingWorldSource = this.worldMgr.worldSource as PendingWorldSource;
         pending.resetPage();
         pending.loadPendingRealms(this._onGalaxyLoaded);
      }
      
      private function _onGalaxyLoaded(success:Boolean) : void
      {
         this.onGalaxyLoaded.dispatch(success);
      }
      
      public function prepareCurrentRealm() : Boolean
      {
         var newBiome:String = this.worldMgr.getCurBiome();
         if(newBiome == this._loadBiome)
         {
            this._gameData.worldRandoms.seed = this.worldMgr.curRealmSeed;
            this.gameData.worldRandoms.refreshMaps();
            return true;
         }
         this.changeBiome(newBiome);
         return false;
      }
      
      public function changeBiome(newBiome:String) : void
      {
         this._loadBiome = newBiome;
         this.loadCurBiome();
      }
      
      public function clearBiome() : void
      {
         this.gameData.fgLayer.reset();
         this.gameData.bgLayer.reset();
         this.gameData.tileMaps = new Dictionary();
      }
      
      private function initGameData() : void
      {
         var gameData:LandGameData = this._gameData = new LandGameData();
         gameData.mapOffsetX = -this.offscreenTilePadding;
         gameData.worldRandoms = new WorldRandoms(this._worldMgr.galaxy);
      }
      
      protected function initTileLayers() : void
      {
         this._sceneBitmapData = new BitmapData(2800,2800,false);
         var renderContext:RenderContext = new RenderContext(this._sceneBitmapData);
         renderContext.init(-this.offscreenTilePadding,0);
         this.gameData.bgLayer = new TileLayer("background",renderContext);
         this.gameData.fgLayer = new TileLayer("foreground",renderContext);
      }
      
      public function get sceneDataURL() : String
      {
         return super.shellApi.dataPrefix + "lab1/";
      }
      
      public function get islandDataURL() : String
      {
         return super.shellApi.dataPrefix + "scenes/lands/";
      }
      
      public function get sharedAssetURL() : String
      {
         return super.shellApi.assetPrefix + "scenes/lands/shared/";
      }
   }
}

