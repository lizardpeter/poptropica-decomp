package game.scenes.lands.shared.classes
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.BiomeTileSwapper;
   import game.scenes.lands.shared.tileLib.classes.LandProgress;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.classes.WorldRandoms;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.world.LandWorldManager;
   import game.scenes.lands.shared.world.RealmBiomeData;
   
   public class LandGameData
   {
      
      public var worldMgr:LandWorldManager;
      
      public var mapOffsetX:int;
      
      public var inventory:LandInventory;
      
      public var progress:LandProgress;
      
      public var tileSets:Dictionary;
      
      public var tileMaps:Dictionary;
      
      public var tileSwapper:BiomeTileSwapper;
      
      public var tileHits:TileBitmapHits;
      
      public var preventSceneSave:Boolean = false;
      
      private var _sceneMustSave:Boolean;
      
      public var saveDataPending:Boolean;
      
      public var saveResourcesPending:Boolean;
      
      public var tileSpecials:Dictionary;
      
      public var biomeData:RealmBiomeData;
      
      public var worldRandoms:WorldRandoms;
      
      public var clock:LandClock;
      
      public var fgLayer:TileLayer;
      
      public var bgLayer:TileLayer;
      
      public function LandGameData()
      {
         super();
         this.tileMaps = new Dictionary();
         this.tileSets = new Dictionary();
         this.tileSpecials = new Dictionary(true);
         this.clock = new LandClock();
         this.biomeData = new RealmBiomeData();
      }
      
      public function get sceneMustSave() : Boolean
      {
         return this.preventSceneSave == false && this._sceneMustSave;
      }
      
      public function set sceneMustSave(b:Boolean) : void
      {
         this._sceneMustSave = this.saveDataPending = b;
      }
      
      public function destroy() : void
      {
         this.fgLayer.destroy();
         this.bgLayer.destroy();
         this.progress.destroy();
         this.fgLayer = null;
         this.bgLayer = null;
      }
      
      public function getFGLayer() : TileLayer
      {
         return this.fgLayer;
      }
      
      public function getBGLayer() : TileLayer
      {
         return this.bgLayer;
      }
      
      public function getDecalMap() : TileMap
      {
         return this.tileMaps["decal"];
      }
      
      public function getTerrainMap() : TileMap
      {
         return this.tileMaps["terrain"];
      }
      
      public function getDecalSet() : TileSet
      {
         return this.tileSets["decal"];
      }
   }
}

