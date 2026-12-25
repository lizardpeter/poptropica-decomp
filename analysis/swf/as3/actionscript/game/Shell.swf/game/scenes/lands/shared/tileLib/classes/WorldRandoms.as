package game.scenes.lands.shared.tileLib.classes
{
   import flash.display.BitmapData;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import game.scenes.lands.shared.classes.Location;
   import game.scenes.lands.shared.world.LandGalaxy;
   
   public class WorldRandoms
   {
      
      private var _mapCols:int = 0;
      
      private const mapWidth:int = 128;
      
      private const mapHeight:int = 128;
      
      protected var _curSeed:uint = 0;
      
      public var terrainMap:RandomMap;
      
      public var randMap:RandomMap;
      
      public var treeMap:RandomMap;
      
      private var galaxy:LandGalaxy;
      
      private const treeSpacingScale:uint = 4;
      
      private const forestScale:uint = 180;
      
      public function WorldRandoms(g:LandGalaxy)
      {
         super();
         this.galaxy = g;
         this.terrainMap = new RandomMap(0,128,128);
         this.randMap = new RandomMap(0,128,128);
         this.treeMap = new RandomMap(0,128,128);
      }
      
      public function set seed(s:uint) : void
      {
         this._curSeed = s;
         this.terrainMap.seed = s;
         this.randMap.seed = this.sceneSeed;
      }
      
      public function get seed() : uint
      {
         return this._curSeed;
      }
      
      public function setMapSize(rows:int, cols:int) : void
      {
         this._mapCols = cols - 4;
      }
      
      public function refreshMaps() : void
      {
         var curLoc:Location = this.galaxy.curLoc;
         var offsetPoint:Point = new Point(curLoc.x * this._mapCols);
         if(curLoc.x == this.galaxy.maxSceneX)
         {
            this.terrainMap.interpolatePerlin(128 / 2,128 / 2,offsetPoint,new Point(-this._mapCols,0));
         }
         else
         {
            this.terrainMap.makeOffsetPerlin(offsetPoint,128 / 2,128 / 2);
         }
         this.refreshTreeMap(offsetPoint);
         this.terrainMap.reset();
         this.randMap.reset();
         this.randMap.seed = this.sceneSeed;
         this.randMap.makeNoise();
      }
      
      private function refreshTreeMap(offsetPoint:Point) : void
      {
         var offsets:Array = [offsetPoint];
         var bmd:BitmapData = this.treeMap.getBitmapData();
         bmd.perlinNoise(4,4,1,seed,false,true,1,true,offsets);
         var bmd2:BitmapData = new BitmapData(128,128,false,16777215);
         bmd2.perlinNoise(180,180,1,seed + 1,false,true,1,true,offsets);
         bmd.draw(bmd2,null,null,"multiply");
         bmd.applyFilter(bmd,bmd.rect,new Point(0,0),makeContrastFilter(1));
         bmd2.dispose();
      }
      
      private function makeContrastFilter(contrast:Number) : ColorMatrixFilter
      {
         var s:Number = contrast + 1;
         var o:Number = 128 * (1 - contrast);
         var m:Array = new Array(s,0,0,0,o,0,s,0,0,o,0,0,s,0,o,0,0,0,1,0);
         return new ColorMatrixFilter(m);
      }
      
      public function get sceneSeed() : uint
      {
         return (this._curSeed + this.galaxy.curLoc.x) % 4294967295;
      }
      
      public function destroy() : void
      {
         this.terrainMap.destroy();
         this.randMap.destroy();
      }
      
      public function get perlinOffset() : Point
      {
         return new Point(this.galaxy.curLoc.x * this._mapCols,0);
      }
      
      public function get offsetX() : int
      {
         return this.galaxy.curLoc.x * this._mapCols;
      }
      
      public function get mapCols() : int
      {
         return this._mapCols;
      }
   }
}

