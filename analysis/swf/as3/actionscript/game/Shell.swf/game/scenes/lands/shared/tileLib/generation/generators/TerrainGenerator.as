package game.scenes.lands.shared.tileLib.generation.generators
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   
   public class TerrainGenerator extends MapGenerator
   {
      
      public var minDirtHeight:int = 10;
      
      public var maxDirtHeight:int = 38;
      
      public var minStoneHeight:int = 0;
      
      public var maxStoneHeight:int = 44;
      
      public var grassType:int = 4;
      
      public var dirtType:int = 2;
      
      public var stoneType:int = 1;
      
      public function TerrainGenerator(tmap:TileMap)
      {
         super(tmap);
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         this.randomMap = gameData.worldRandoms.terrainMap;
         this.fillTo(this.dirtType,this.minDirtHeight,this.maxDirtHeight,24);
         this.fillTo(this.stoneType,this.minStoneHeight,this.maxStoneHeight,30);
         this.addTopGrass();
      }
      
      private function addTopGrass() : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = this.tileMap.getTiles();
         var prevRow:Vector.<LandTile> = tiles[0];
         var rows:int = this.tileMap.rows;
         var cols:int = this.tileMap.cols;
         for(r = 1; r < rows; )
         {
            curRow = tiles[r];
            for(c = cols - 1; c >= 0; )
            {
               if(curRow[c].type == dirtType && prevRow[c].type == 0)
               {
                  curRow[c].type = grassType;
               }
               c--;
            }
            prevRow = curRow;
            r++;
         }
      }
      
      private function fillTo(curType:int, minHeight:int, maxHeight:int, perlinY:*) : void
      {
         var h:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = this.tileMap.getTiles();
         var rows:int = tiles.length - 1;
         for(c = this.tileMap.cols - 1; c >= 0; )
         {
            h = minHeight + (maxHeight - minHeight) * this.randomMap.getNumberAt(c,perlinY);
            h = rows - h;
            while(h <= rows)
            {
               tiles[h++][c].type = curType;
            }
            c--;
         }
      }
      
      private function fillBottom(curType:int) : void
      {
         var tile:LandTile = null;
         var c:int = 0;
         var r:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = this.tileMap.getTiles();
         var rows:int = tiles.length - 1;
         for(c = this.tileMap.cols - 1; c >= 0; )
         {
            for(r = rows; r >= 0; )
            {
               tile = tiles[r][c];
               if(tile.type != 0)
               {
                  break;
               }
               tile.type = curType;
               r--;
            }
            c--;
         }
      }
   }
}

