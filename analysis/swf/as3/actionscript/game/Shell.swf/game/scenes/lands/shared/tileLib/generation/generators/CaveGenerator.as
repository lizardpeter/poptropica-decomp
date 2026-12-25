package game.scenes.lands.shared.tileLib.generation.generators
{
   import flash.display.BitmapData;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   import game.scenes.lands.shared.tileLib.classes.WorldRandoms;
   
   public class CaveGenerator extends MapGenerator
   {
      
      public var perlinWidth:int = 64;
      
      public var perlinHeight:int = 64;
      
      public var perlinBase:int = 12;
      
      public var cutThreshold:int = 13762560;
      
      public function CaveGenerator(tmap:TileMap)
      {
         super(tmap);
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         var r:int = 0;
         var c:int = 0;
         var cutMap:RandomMap = this.makeCutBitmap(this.perlinWidth,this.perlinHeight,this.perlinBase,gameData.worldRandoms);
         var tiles:Vector.<Vector.<LandTile>> = this.tileMap.getTiles();
         for(r = tiles.length - 1; r >= 0; )
         {
            for(c = this.tileMap.cols - 1; c >= 0; )
            {
               if(cutMap.getIntAt(c,r) > this.cutThreshold)
               {
                  this.tileMap.clearTileAt(r,c);
               }
               c--;
            }
            r--;
         }
         cutMap.destroy();
      }
      
      private function makeCutBitmap(width:int, height:int, baseSize:int, randoms:WorldRandoms) : RandomMap
      {
         var rm:RandomMap = new RandomMap(randoms.seed,width,height);
         var scrollArray:Array = [randoms.perlinOffset];
         var bmd:BitmapData = rm.getBitmapData();
         bmd.perlinNoise(1.5 * baseSize,baseSize,1,randoms.seed,false,false,1,true,scrollArray);
         var bmd2:BitmapData = new BitmapData(width,height,false,0);
         bmd2.perlinNoise(4 * baseSize,4 * baseSize,1,randoms.seed + 1,false,true,1,true,scrollArray);
         bmd.draw(bmd2,null,null,"difference");
         bmd2.perlinNoise(10 * baseSize,10 * baseSize,1,randoms.seed + 2,false,true,1,true,scrollArray);
         bmd2.applyFilter(bmd2,bmd2.rect,new Point(0,0),this.makeContrastFilter(2));
         bmd.draw(bmd2,null,null,"multiply");
         bmd2.dispose();
         bmd.applyFilter(bmd,bmd.rect,new Point(0,0),this.makeContrastFilter(2));
         return rm;
      }
      
      private function makeContrastFilter(contrast:Number) : ColorMatrixFilter
      {
         var s:Number = contrast + 1;
         var o:Number = 128 * (1 - contrast);
         var m:Array = new Array(s,0,0,0,o,0,s,0,0,o,0,0,s,0,o,0,0,0,1,0);
         return new ColorMatrixFilter(m);
      }
   }
}

