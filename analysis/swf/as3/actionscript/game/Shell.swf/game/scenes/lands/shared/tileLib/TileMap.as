package game.scenes.lands.shared.tileLib
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.generation.generators.MapGenerator;
   import game.scenes.lands.shared.tileLib.renderers.MapRenderer;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TileMap
   {
      
      protected var _rows:int;
      
      protected var _cols:int;
      
      protected var tiles:Vector.<Vector.<LandTile>>;
      
      public var tileSet:TileSet;
      
      public var layer:TileLayer;
      
      public var name:String;
      
      public var drawOrder:int = 0;
      
      public var drawHits:Boolean = true;
      
      public var cur_search:uint = 0;
      
      public var tileSize:int = 64;
      
      public var renderers:Vector.<MapRenderer>;
      
      public var generators:Vector.<MapGenerator>;
      
      public function TileMap(mapName:String = null)
      {
         super();
         this.name = mapName;
      }
      
      public function setTileSize(newSize:int) : void
      {
         this.tileSize = newSize;
      }
      
      public function init(rows:int, cols:int) : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var tile:* = null;
         var i:int = 0;
         var j:int = 0;
         this._rows = rows;
         this._cols = cols;
         this.tiles = new Vector.<Vector.<LandTile>>(this._rows);
         var jiggle:Number = this.tileSize / 10;
         for(i = this._rows - 1; i >= 0; )
         {
            curRow = new Vector.<LandTile>(this._cols);
            for(j = this._cols - 1; j >= 0; )
            {
               (curRow[j] = new LandTile(i,j)).jiggle(jiggle);
               j--;
            }
            this.tiles[i] = curRow;
            i--;
         }
      }
      
      public function initNoJiggle(rows:int, cols:int) : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var tile:LandTile = null;
         var i:int = 0;
         var j:int = 0;
         this._rows = rows;
         this._cols = cols;
         this.tiles = new Vector.<Vector.<LandTile>>(this._rows);
         for(i = this._rows - 1; i >= 0; )
         {
            curRow = new Vector.<LandTile>(this._cols);
            for(j = this._cols - 1; j >= 0; )
            {
               curRow[j] = tile = new LandTile(i,j);
               j--;
            }
            this.tiles[i] = curRow;
            i--;
         }
      }
      
      public function beginSearch() : void
      {
         this.cur_search++;
      }
      
      public function fillType(tile:LandTile, type:uint) : void
      {
         if(this.tileSet.allowMixedTiles)
         {
            tile.type |= type;
         }
         else
         {
            tile.type = type;
         }
      }
      
      public function fillTypeAt(r:int, c:int, type:uint) : void
      {
         if(this.tileSet.allowMixedTiles)
         {
            this.tiles[r][c].type |= type;
         }
         else
         {
            this.tiles[r][c].type = type;
         }
      }
      
      public function fillTile(tile:LandTile, type:uint) : void
      {
         tile.type = type;
      }
      
      public function clearType(tile:LandTile, type:uint) : void
      {
         tile.type ^= type;
      }
      
      public function clearTypeAt(r:int, c:int, type:uint) : void
      {
         this.tiles[r][c].type ^= type;
      }
      
      public function clearTileAt(r:int, c:int) : void
      {
         this.tiles[r][c].type = 0;
      }
      
      public function getTileType(r:int, c:int) : uint
      {
         return this.tiles[r][c].type;
      }
      
      public function get length() : int
      {
         return this.rows * this.cols;
      }
      
      public function clearAllTiles() : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var i:int = 0;
         var j:int = 0;
         for(i = this._rows - 1; i >= 0; )
         {
            curRow = this.tiles[i];
            for(j = this._cols - 1; j >= 0; )
            {
               curRow[j].type = 0;
               j--;
            }
            i--;
         }
      }
      
      public function resetSearch() : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var i:int = 0;
         var j:int = 0;
         this.cur_search = 0;
         for(i = this._rows - 1; i >= 0; )
         {
            curRow = this.tiles[i];
            for(j = this._cols - 1; j >= 0; )
            {
               curRow[j].search_id = 0;
               j--;
            }
            i--;
         }
      }
      
      public function pushNeighbors(list:Vector.<LandTile>, r:int, c:int) : void
      {
         if(r > 0)
         {
            list.push(this.tiles[r - 1][c]);
         }
         if(r + 1 < this._rows)
         {
            list.push(this.tiles[r + 1][c]);
         }
         if(c > 0)
         {
            list.push(this.tiles[r][c - 1]);
         }
         if(c + 1 < this._cols)
         {
            list.push(this.tiles[r][c + 1]);
         }
      }
      
      public function pushTileIfType(list:Vector.<LandTile>, r:int, c:int, typeMask:uint = 16777215) : void
      {
         if(r < 0 || r >= this._rows || c < 0 || c >= this._cols)
         {
            return;
         }
         var t:LandTile = this.tiles[r][c];
         if((t.type & typeMask) != 0)
         {
            list.push(t);
         }
      }
      
      public function pushTileIfEmpty(list:Vector.<LandTile>, r:int, c:int) : void
      {
         if(r < 0 || r >= this._rows || c < 0 || c >= this._cols)
         {
            return;
         }
         var t:LandTile = this.tiles[r][c];
         if(t.type == 0)
         {
            list.push(t);
         }
      }
      
      final public function getTile(r:int, c:int) : LandTile
      {
         if(!this.tiles)
         {
            return null;
         }
         if(r < 0 || r >= this.tiles.length)
         {
            return null;
         }
         if(!this.tiles[r])
         {
            return null;
         }
         if(c < 0 || c >= this.tiles[r].length)
         {
            return null;
         }
         return this.tiles[r][c];
      }
      
      public function hasType(tile:LandTile, type:uint) : Boolean
      {
         if(this.tileSet.allowMixedTiles)
         {
            return (tile.type & type) != 0;
         }
         return tile.type == type;
      }
      
      public function hasTypeAt(r:int, c:int, type:uint) : Boolean
      {
         if(this.tileSet.allowMixedTiles)
         {
            return (this.getTileType(r,c) & type) != 0;
         }
         return this.getTileType(r,c) == type;
      }
      
      public function fillRange(row:int, col:int, maxRow:int, maxCol:int, type:uint, maxFills:int) : int
      {
         var c:int = 0;
         var tile:LandTile = null;
         var count:int = 0;
         if(row < 0)
         {
            row = 0;
         }
         if(maxRow > this.rows)
         {
            maxRow = this.rows;
         }
         if(col < 0)
         {
            col = 0;
         }
         if(maxCol > this.cols)
         {
            maxCol = this.cols;
         }
         if(this.tileSet.allowMixedTiles)
         {
            while(row < maxRow)
            {
               for(c = col; c < maxCol; )
               {
                  tile = this.tiles[row][c];
                  if((tile.type & type) == 0)
                  {
                     this.tiles[row][c].type |= type;
                     if(++count >= maxFills)
                     {
                        return count;
                     }
                  }
                  c++;
               }
               row++;
            }
         }
         else
         {
            while(row < maxRow)
            {
               for(c = col; c < maxCol; )
               {
                  tile = this.tiles[row][c];
                  if(tile.type != type)
                  {
                     this.tiles[row][c].type = type;
                     if(++count >= maxFills)
                     {
                        return count;
                     }
                  }
                  c++;
               }
               row++;
            }
         }
         return count;
      }
      
      public function clearTypeRange(row:int, col:int, maxRow:int, maxCol:int, type:uint) : int
      {
         var c:int = 0;
         var tile:LandTile = null;
         var count:int = 0;
         if(row < 0)
         {
            row = 0;
         }
         if(maxRow > this.rows)
         {
            maxRow = this.rows;
         }
         if(col < 0)
         {
            col = 0;
         }
         if(maxCol > this.cols)
         {
            maxCol = this.cols;
         }
         if(this.allowMixedTiles)
         {
            while(row < maxRow)
            {
               for(c = col; c < maxCol; )
               {
                  tile = this.tiles[row][c];
                  if((tile.type & type) != 0)
                  {
                     count++;
                     tile.type ^= type;
                  }
                  c++;
               }
               row++;
            }
         }
         else
         {
            while(row < maxRow)
            {
               for(c = col; c < maxCol; )
               {
                  tile = this.tiles[row][c];
                  if(tile.type == type)
                  {
                     count++;
                     tile.type = 0;
                  }
                  c++;
               }
               row++;
            }
         }
         return count;
      }
      
      public function getTypeAt(r:int, c:int) : TileType
      {
         var codeBit:uint = 0;
         var tileCode:uint = this.getTileType(r,c);
         if(this.tileSet.allowMixedTiles == true)
         {
            codeBit = 1;
            while(tileCode > 0)
            {
               if(codeBit & tileCode)
               {
                  return this.tileSet.typesByCode[codeBit];
               }
               codeBit <<= 1;
            }
            return null;
         }
         return this.tileSet.typesByCode[tileCode];
      }
      
      final public function getType(tile:LandTile) : TileType
      {
         return this.tileSet.getType(tile);
      }
      
      public function getTypesAt(r:Number, c:Number) : Array
      {
         var a:Array = null;
         var codeBit:uint = 0;
         var tileCode:uint = this.getTileType(r,c);
         if(this.tileSet.allowMixedTiles == true)
         {
            a = [];
            codeBit = 1;
            while(tileCode > 0)
            {
               if(codeBit & tileCode)
               {
                  a.push(this.tileSet.typesByCode[codeBit]);
               }
               tileCode ^= codeBit;
               codeBit <<= 1;
            }
            return a;
         }
         return [this.tileSet.typesByCode[tileCode]];
      }
      
      public function addTopRows(numRows:int) : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var i:int = 0;
         var j:int = 0;
         for(i = this.tiles.length - 1; i >= 0; )
         {
            curRow = this.tiles[i];
            for(j = cols - 1; j >= 0; )
            {
               curRow[j].row += numRows;
               j--;
            }
            i--;
         }
         for(i = numRows - 1; i >= 0; )
         {
            curRow = new Vector.<LandTile>(this._cols);
            for(j = this._cols - 1; j >= 0; )
            {
               curRow[j] = new LandTile(i,j);
               j--;
            }
            this.tiles.unshift(curRow);
            i--;
         }
         this._rows += numRows;
      }
      
      public function addRows(numRows:int) : void
      {
         var curRow:Vector.<LandTile> = undefined;
         var tile:* = null;
         var i:int = 0;
         var j:int = 0;
         var jiggle:Number = this.tileSize / 10;
         for(i = 0; i < numRows; )
         {
            curRow = new Vector.<LandTile>(this._cols);
            for(j = this._cols - 1; j >= 0; )
            {
               (curRow[j] = new LandTile(this._rows + i,j)).jiggle(jiggle);
               j--;
            }
            this.tiles.push(curRow);
            i++;
         }
         this._rows += numRows;
      }
      
      public function addCols(numCols:int) : void
      {
         var tileRow:Vector.<LandTile> = undefined;
         var tile:* = null;
         var r:int = 0;
         var c:int = 0;
         var jiggle:Number = this.tileSize / 10;
         var newCols:int = numCols + this._cols;
         for(r = 0; r < this._rows; )
         {
            tileRow = this.rows[r];
            tileRow.length = newCols;
            for(c = this._cols; c < newCols; )
            {
               (tileRow[c] = new LandTile(r,c)).jiggle(jiggle);
               c++;
            }
            r++;
         }
      }
      
      public function resize(newRows:int, newCols:int) : void
      {
         var tileRow:Vector.<LandTile> = undefined;
         var tile:* = null;
         var jiggle:Number = NaN;
         var r:int = 0;
         var c:int = 0;
         if(newRows > _rows)
         {
            this.addRows(newRows - rows);
         }
         else if(newRows < _rows)
         {
            this.tiles.length = newRows;
            this._rows = newRows;
         }
         if(newCols != this._cols)
         {
            jiggle = this.tileSize / 10;
            for(r = 0; r < this._rows; )
            {
               tileRow = this.tiles[r];
               tileRow.length = newCols;
               for(c = this._cols; c < newCols; )
               {
                  (tileRow[c] = new LandTile(r,c)).jiggle(jiggle);
                  c++;
               }
               r++;
            }
            this._cols = newCols;
         }
      }
      
      public function setTiles(newTiles:Vector.<Vector.<LandTile>>) : void
      {
         this.tiles = newTiles;
         this._rows = newTiles.length;
         if(_rows > 0)
         {
            this._cols = newTiles[0].length;
         }
         else
         {
            this._cols = 0;
         }
      }
      
      public function getTileLoc(tile:LandTile) : Point
      {
         return new Point(tile.col * this.tileSize,tile.row * this.tileSize);
      }
      
      public function getTileAt(x:Number, y:Number) : LandTile
      {
         return this.getTile(Math.floor(y / this.tileSize),Math.floor(x / this.tileSize));
      }
      
      public function getTiles() : Vector.<Vector.<LandTile>>
      {
         return this.tiles;
      }
      
      public function canDrawSlope(emptyRow:int, emptyCol:int, dr:int, dc:int, tileType:uint) : Boolean
      {
         if(this.countNeighborsOfType(emptyRow,emptyCol,tileType) >= 3)
         {
            return false;
         }
         var r:int = emptyRow + dr;
         if(r < 0 || r >= this.rows)
         {
            return true;
         }
         var c:int = emptyCol + dc;
         if(c < 0 || c >= this.cols)
         {
            return true;
         }
         if(this.tiles[r][c].type != tileType)
         {
            return true;
         }
         r = emptyRow - dr;
         if(r < 0 || r >= this.rows)
         {
            return true;
         }
         c = emptyCol - dc;
         if(c < 0 || c >= this.cols)
         {
            return true;
         }
         if(this.tiles[r][c].type != tileType)
         {
            return true;
         }
         return false;
      }
      
      public function countNeighborsOfType(r:int, c:int, type:uint) : int
      {
         var count:int = 0;
         if(r > 0 && this.tiles[r - 1][c].type == type)
         {
            count++;
         }
         if(r + 1 < this._rows && this.tiles[r + 1][c].type == type)
         {
            count++;
         }
         if(c > 0 && this.tiles[r][c - 1].type == type)
         {
            count++;
         }
         if(c + 1 < this._cols && this.tiles[r][c + 1].type == type)
         {
            count++;
         }
         return count;
      }
      
      public function copyTo(destMap:TileMap, startRow:int, startCol:int) : void
      {
         var r:int = 0;
         var c:int = 0;
         var destTiles:Vector.<Vector.<LandTile>> = destMap.getTiles();
         var maxRow:int = this._rows;
         if(startRow + maxRow >= destTiles.length)
         {
            maxRow = destTiles.length - startRow;
         }
         var maxCol:int = this._cols;
         if(startCol + maxCol >= destMap.cols)
         {
            maxCol = destMap.cols - startCol;
         }
         for(r = maxRow - 1; r >= 0; )
         {
            for(c = maxCol - 1; c >= 0; )
            {
               destTiles[startRow + r][startCol + c].type = this.tiles[r][c].type;
               c--;
            }
            r--;
         }
      }
      
      public function copyToWithJiggle(destMap:TileMap, startRow:int, startCol:int) : void
      {
         var dest:LandTile = null;
         var src:LandTile = null;
         var r:int = 0;
         var c:int = 0;
         var destTiles:Vector.<Vector.<LandTile>> = destMap.getTiles();
         var maxRow:int = this._rows;
         if(startRow + maxRow >= destTiles.length)
         {
            maxRow = destTiles.length - startRow;
         }
         var maxCol:int = this._cols;
         if(startCol + maxCol >= destMap.cols)
         {
            maxCol = destMap.cols - startCol;
         }
         for(r = maxRow - 1; r >= 0; )
         {
            for(c = maxCol - 1; c >= 0; )
            {
               src = this.tiles[r][c];
               dest = destTiles[startRow + r][startCol + c];
               dest.type = src.type;
               if(src.type != 0)
               {
                  dest.tileDataX = src.tileDataX;
                  dest.tileDataY = src.tileDataY;
               }
               c--;
            }
            r--;
         }
      }
      
      public function copyFrom(srcMap:TileMap, startRow:int, startCol:int) : void
      {
         var r:int = 0;
         var c:int = 0;
         var srcTiles:Vector.<Vector.<LandTile>> = srcMap.getTiles();
         var maxRow:int = this._rows;
         if(startRow + maxRow >= srcTiles.length)
         {
            maxRow = srcTiles.length - startRow;
         }
         var maxCol:int = this._cols;
         if(startCol + maxCol >= srcMap.cols)
         {
            maxCol = srcMap.cols - startCol;
         }
         for(r = maxRow - 1; r >= 0; )
         {
            for(c = maxCol - 1; c >= 0; )
            {
               this.tiles[r][c].type = srcTiles[startRow + r][startCol + c].type;
               c--;
            }
            r--;
         }
      }
      
      public function copyFromDecal(srcMap:TileMap, startRow:int, startCol:int) : void
      {
         var dest:LandTile = null;
         var src:LandTile = null;
         var r:int = 0;
         var c:int = 0;
         var srcTiles:Vector.<Vector.<LandTile>> = srcMap.getTiles();
         var maxRow:int = this._rows;
         if(startRow + maxRow >= srcTiles.length)
         {
            maxRow = srcTiles.length - startRow;
         }
         var maxCol:int = this._cols;
         if(startCol + maxCol >= srcMap.cols)
         {
            maxCol = srcMap.cols - startCol;
         }
         for(r = maxRow - 1; r >= 0; )
         {
            for(c = maxCol - 1; c >= 0; )
            {
               dest = this.tiles[r][c];
               src = srcTiles[startRow + r][startCol + c];
               dest.type = src.type;
               dest.tileDataX = src.tileDataX;
               dest.tileDataY = src.tileDataY;
               c--;
            }
            r--;
         }
      }
      
      public function findUnloadedTiles(loadDict:Dictionary, fromSet:TileSet = null) : Boolean
      {
         var typesById:Dictionary = null;
         var typeCode:uint = 0;
         var tileType:TileType = null;
         var r:int = 0;
         var c:int = 0;
         if(fromSet)
         {
            typesById = fromSet.typesByCode;
         }
         else
         {
            typesById = this.tileSet.typesByCode;
         }
         var hasLoads:Boolean = false;
         for(r = this._rows - 1; r >= 0; )
         {
            for(c = this._cols - 1; c >= 0; )
            {
               typeCode = this.tiles[r][c].type;
               if(typeCode != 0)
               {
                  tileType = typesById[typeCode];
                  if(tileType == null)
                  {
                     this.tiles[r][c].type = 0;
                  }
                  else if(tileType.image == null)
                  {
                     loadDict[tileType] = tileType;
                     hasLoads = true;
                  }
               }
               c--;
            }
            r--;
         }
         return hasLoads;
      }
      
      public function get rows() : int
      {
         return this._rows;
      }
      
      public function get cols() : int
      {
         return this._cols;
      }
      
      public function get allowMixedTiles() : Boolean
      {
         return this.tileSet.allowMixedTiles;
      }
      
      public function destroy() : void
      {
         var r:int = 0;
         var i:int = 0;
         for(r = this._rows - 1; r >= 0; )
         {
            this.tiles[r].length = 0;
            r--;
         }
         this.tiles.length = 0;
         this.tiles = null;
         for(i = this.renderers.length - 1; i >= 0; )
         {
            this.renderers[i].destroy();
            i--;
         }
         this.renderers = null;
         for(i = this.generators.length - 1; i >= 0; )
         {
            this.generators[i].destroy();
            i--;
         }
         this.generators = null;
      }
   }
}

