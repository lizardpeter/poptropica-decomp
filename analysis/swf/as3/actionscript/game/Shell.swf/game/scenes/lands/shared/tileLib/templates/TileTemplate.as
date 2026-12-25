package game.scenes.lands.shared.tileLib.templates
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   
   public class TileTemplate
   {
      
      private var _width:int;
      
      private var _height:int;
      
      private var grids:Dictionary;
      
      public var rowOffset:int = 0;
      
      public function TileTemplate()
      {
         super();
      }
      
      public function createTemplate(maps:Dictionary, startX:int, startY:int, width:int, height:int, specials:Dictionary) : void
      {
         var tsize:int = 0;
         var newMap:TileMap = null;
         this.grids = new Dictionary();
         this._width = width;
         this._height = height;
         for each(var map:TileMap in maps)
         {
            tsize = map.tileSize;
            newMap = this.makeTemplateGrid(map,startY / tsize,Math.ceil((startY + height) / tsize) - 1,startX / tsize,Math.ceil((startX + width) / tsize) - 1);
            if(newMap != null)
            {
               if(newMap.tileSet.setType == "decal")
               {
                  this.removeTreasures(newMap,specials);
               }
            }
         }
      }
      
      public function setTemplateData(template_grids:Dictionary, twidth:int, theight:int) : void
      {
         this.grids = template_grids;
         this._width = twidth;
         this._height = theight;
      }
      
      public function getGrids() : Dictionary
      {
         return this.grids;
      }
      
      public function pasteTemplate(maps:Dictionary, startX:int, startY:int) : void
      {
         var tempMap:TileMap = null;
         if(startX < 0)
         {
            startX = 0;
         }
         if(startY < 0)
         {
            startY = 0;
         }
         for each(var map:TileMap in maps)
         {
            tempMap = this.grids[map.name];
            if(tempMap != null)
            {
               if(map.tileSet.setType == "decal")
               {
                  tempMap.copyToWithJiggle(map,startY / map.tileSize,startX / map.tileSize);
               }
               else
               {
                  tempMap.copyTo(map,startY / map.tileSize,startX / map.tileSize);
               }
            }
         }
      }
      
      private function makeTemplateGrid(map:TileMap, minRow:int, maxRow:int, minCol:int, maxCol:int) : TileMap
      {
         if(maxRow >= map.rows)
         {
            maxRow = map.rows - 1;
         }
         if(maxCol >= map.cols)
         {
            maxCol = map.cols - 1;
         }
         if(!nonEmptyInRect(map,minRow,maxRow,minCol,maxCol))
         {
            return null;
         }
         var grid:TileMap = new TileMap(map.name);
         grid.tileSet = map.tileSet;
         grid.init(maxRow - minRow + 1,maxCol - minCol + 1);
         grid.tileSize = map.tileSize;
         if(map.tileSet.setType == "decal")
         {
            grid.copyFromDecal(map,minRow,minCol);
         }
         else
         {
            grid.copyFrom(map,minRow,minCol);
         }
         this.grids[map.name] = grid;
         return grid;
      }
      
      private function removeTreasures(grid:TileMap, specials:Dictionary) : void
      {
         var tile:LandTile = null;
         var type:ClipTileType = null;
         var special:TileTypeSpecial = null;
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = grid.getTiles();
         for(r = tiles.length - 1; r >= 0; )
         {
            for(c = grid.cols - 1; c >= 0; )
            {
               tile = tiles[r][c];
               if(tile.type != 0)
               {
                  type = grid.getType(tile) as ClipTileType;
                  if(type.cost > 1)
                  {
                     tile.type = 0;
                  }
                  else
                  {
                     special = specials[type];
                     if(special != null && (special.bonus > 0 || special.refund))
                     {
                        tile.type = 0;
                     }
                  }
               }
               c--;
            }
            r--;
         }
      }
      
      private function nonEmptyInRect(tMap:TileMap, minRow:int, maxRow:int, minCol:int, maxCol:int) : Boolean
      {
         var r:int = 0;
         var c:int = 0;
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
      
      public function get width() : int
      {
         return this._width;
      }
      
      public function get height() : int
      {
         return this._height;
      }
   }
}

