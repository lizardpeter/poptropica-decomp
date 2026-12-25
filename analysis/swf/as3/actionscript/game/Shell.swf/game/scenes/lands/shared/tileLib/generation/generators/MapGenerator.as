package game.scenes.lands.shared.tileLib.generation.generators
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   
   public class MapGenerator
   {
      
      public var pass:int = 1;
      
      protected var tileSet:TileSet;
      
      protected var tileMap:TileMap;
      
      protected var randomMap:RandomMap;
      
      public function MapGenerator(tmap:TileMap = null)
      {
         super();
         if(tmap)
         {
            this.tileMap = tmap;
            this.tileSet = tmap.tileSet;
         }
      }
      
      public function generate(gameData:LandGameData = null) : void
      {
      }
      
      protected function isTopTileAt(tMap:TileMap, r:int, c:int) : Boolean
      {
         if(r <= 0 || tMap.getTileType(r,c) == 0 || tMap.getTileType(r - 1,c) != 0)
         {
            return false;
         }
         return true;
      }
      
      protected function getTopRow(tMap:TileMap, c:int) : int
      {
         var r:int = 2;
         var max:int = tMap.rows - 1;
         while(r < max)
         {
            if(tMap.getTileType(r,c) > 0)
            {
               return r;
            }
            r++;
         }
         return -1;
      }
      
      protected function getTopTile(tMap:TileMap, c:int) : LandTile
      {
         var tile:LandTile = null;
         var r:int = 2;
         var max:int = tMap.rows - 1;
         while(r < max)
         {
            tile = tMap.getTile(r,c);
            if(tile.type != 0)
            {
               return tile;
            }
            r++;
         }
         return null;
      }
      
      protected function isTopTypeAt(tMap:TileMap, r:int, c:int, type:uint) : Boolean
      {
         if(r <= 0 || tMap.getTileType(r,c) != type || tMap.getTileType(r - 1,c) != 0)
         {
            return false;
         }
         return true;
      }
      
      protected function isTopTile(tMap:TileMap, tile:LandTile) : Boolean
      {
         if(tile.type == 0 || tile.row <= 0 || tMap.getTileType(tile.row - 1,tile.col) != 0)
         {
            return false;
         }
         return true;
      }
      
      protected function getRandomTile() : LandTile
      {
         if(this.randomMap)
         {
            return this.tileMap.getTile(Math.floor(this.randomMap.getRandom() * this.tileMap.rows),Math.floor(this.randomMap.getRandom() * this.tileMap.cols));
         }
         return this.tileMap.getTile(Math.floor(Math.random() * this.tileMap.rows),Math.floor(Math.random() * this.tileMap.cols));
      }
      
      protected function tryRandomEmpty(maxTries:int = 10) : LandTile
      {
         var tile:LandTile = null;
         if(this.randomMap)
         {
            while(maxTries-- > 0)
            {
               tile = this.tileMap.getTile(Math.floor(this.randomMap.getRandom() * this.tileMap.rows),Math.floor(this.randomMap.getRandom() * this.tileMap.cols));
               if(tile.type == 0)
               {
                  return tile;
               }
            }
         }
         else
         {
            while(maxTries-- > 0)
            {
               tile = this.tileMap.getTile(Math.floor(Math.random() * this.tileMap.rows),Math.floor(Math.random() * this.tileMap.cols));
               if(tile.type == 0)
               {
                  return tile;
               }
            }
         }
         return null;
      }
      
      protected function getRandomEmpty(tMap:TileMap = null) : LandTile
      {
         var tile:LandTile = null;
         if(tMap == null)
         {
            tMap = this.tileMap;
         }
         if(this.randomMap)
         {
            tile = tMap.getTile(Math.floor(this.randomMap.getRandom() * tMap.rows),Math.floor(this.randomMap.getRandom() * tMap.cols));
         }
         if(tile.type == 0)
         {
            return tile;
         }
         var count:int = tMap.rows * tMap.cols - 1;
         var row:int = tile.row;
         var col:int = tile.col;
         while(true)
         {
            if(++row >= tMap.rows)
            {
               row = 0;
               if(++col >= tMap.cols)
               {
                  col = 0;
               }
            }
            tile = tMap.getTile(row,col);
            if(tile.type == 0)
            {
               break;
            }
            if(--count <= 0)
            {
               return null;
            }
         }
         return tile;
      }
      
      protected function tryRandomFilled(tMap:TileMap = null, maxTries:int = 10) : LandTile
      {
         var tile:LandTile = null;
         if(tMap == null)
         {
            tMap = this.tileMap;
         }
         if(this.randomMap)
         {
            while(maxTries-- > 0)
            {
               tile = tMap.getTile(Math.floor(this.randomMap.getRandom() * tMap.rows),Math.floor(this.randomMap.getRandom() * tMap.cols));
               if(tile.type != 0)
               {
                  return tile;
               }
            }
         }
         return null;
      }
      
      protected function tryRandomType(tMap:TileMap = null, findType:uint = 0, maxTries:int = 10) : LandTile
      {
         var tile:LandTile = null;
         if(tMap == null)
         {
            tMap = this.tileMap;
         }
         if(this.randomMap)
         {
            while(maxTries-- > 0)
            {
               tile = tMap.getTile(Math.floor(this.randomMap.getRandom() * tMap.rows),Math.floor(this.randomMap.getRandom() * tMap.cols));
               if(tile.type == findType)
               {
                  return tile;
               }
            }
         }
         return null;
      }
      
      protected function getRandomWithType(tMap:TileMap = null, findType:uint = 0) : LandTile
      {
         var tile:LandTile = null;
         if(tMap == null)
         {
            tMap = this.tileMap;
         }
         if(this.randomMap)
         {
            tile = tMap.getTile(Math.floor(this.randomMap.getRandom() * tMap.rows),Math.floor(this.randomMap.getRandom() * tMap.cols));
         }
         if(tile.type == findType)
         {
            return tile;
         }
         var count:int = tMap.rows * tMap.cols - 1;
         var row:int = tile.row;
         var col:int = tile.col;
         while(true)
         {
            if(++row >= tMap.rows)
            {
               row = 0;
               if(++col >= tMap.cols)
               {
                  col = 0;
               }
            }
            tile = tMap.getTile(row,col);
            if(tile.type == findType)
            {
               break;
            }
            if(--count <= 0)
            {
               return null;
            }
         }
         return tile;
      }
      
      protected function isNonEmptyInRect(minRow:int, maxRow:int, minCol:int, maxCol:int, tMap:TileMap = null) : Boolean
      {
         var r:int = 0;
         var c:int = 0;
         if(tMap == null)
         {
            tMap = this.tileMap;
         }
         if(minRow < 0)
         {
            minRow = 0;
         }
         if(maxRow >= tMap.rows)
         {
            maxRow = tMap.rows - 1;
         }
         if(minCol < 0)
         {
            minCol = 0;
         }
         if(maxCol >= tMap.cols)
         {
            maxCol = tMap.cols - 1;
         }
         for(r = minRow; r <= maxRow; )
         {
            for(c = minCol; c <= maxCol; )
            {
               if(tMap.getTileType(r,c) != 0)
               {
                  return true;
               }
               c++;
            }
            r++;
         }
         return false;
      }
      
      protected function isMixedTypeInRect(minRow:int, maxRow:int, minCol:int, maxCol:int, type:uint = 0, tMap:TileMap = null) : Boolean
      {
         var r:int = 0;
         var c:int = 0;
         if(tMap == null)
         {
            tMap = this.tileMap;
         }
         if(minRow < 0)
         {
            minRow = 0;
         }
         if(maxRow >= tMap.rows)
         {
            maxRow = tMap.rows - 1;
         }
         if(minCol < 0)
         {
            minCol = 0;
         }
         if(maxCol >= tMap.cols)
         {
            maxCol = tMap.cols - 1;
         }
         for(r = minRow; r <= maxRow; )
         {
            for(c = minCol; c <= maxCol; )
            {
               if((tMap.getTileType(r,c) & type) > 0)
               {
                  return true;
               }
               c++;
            }
            r++;
         }
         return false;
      }
      
      protected function fillCircle(row:int, col:int, radius:Number, type:uint) : void
      {
         var d2:Number = NaN;
         var cmax:int = 0;
         var rmax:int = 0;
         var dr:int = 0;
         var dc:int = 0;
         var r2:Number = radius * radius;
         if(row + radius >= this.tileMap.rows)
         {
            rmax = this.tileMap.rows - row - 1;
         }
         else
         {
            rmax = radius;
         }
         if(col + radius >= this.tileMap.cols)
         {
            cmax = this.tileMap.cols - col - 1;
         }
         else
         {
            cmax = radius;
         }
         for(dr = Math.max(-row,-radius); dr <= rmax; )
         {
            for(dc = Math.max(-col,-radius); dc <= cmax; )
            {
               d2 = dr * dr + dc * dc;
               if(d2 <= r2 && this.randomMap.getRandom() > d2 / r2)
               {
                  this.tileMap.getTile(row + dr,col + dc).type = this.tileMap.getTile(row + dr,col + dc).type | type;
               }
               dc++;
            }
            dr++;
         }
      }
      
      public function setRandomMap(randomMap:RandomMap) : void
      {
         this.randomMap = randomMap;
      }
      
      public function destroy() : void
      {
      }
   }
}

