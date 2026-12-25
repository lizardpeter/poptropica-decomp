package game.scenes.lands.shared.tileLib.renderers
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.painters.BorderPainter;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.BuildingTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class BuildingOutliner extends MapRenderer
   {
      
      private var tileTypes:Vector.<TileType>;
      
      private var curTileType:TileType;
      
      private var curPoint:Point;
      
      private var nextPoint:Point;
      
      private var painter:BorderPainter;
      
      private var tileSet:TileSet;
      
      public function BuildingOutliner(tmap:TileMap, rc:RenderContext)
      {
         super(tmap,rc);
         this.tileSet = this.tileMap.tileSet;
         this.tileTypes = this.tileSet.tileTypes;
         this.curPoint = new Point();
         this.nextPoint = new Point();
         this.painter = new BorderPainter(rc);
      }
      
      override public function prepareTemplate(templateMap:TileMap, templateView:BitmapData) : void
      {
         this.tileMap = templateMap;
         this.painter.drawHits = false;
      }
      
      override public function render() : void
      {
         this.painter.startPaintBatch();
         this.drawLocal(0,0,this.tileMap.rows - 1,this.tileMap.cols - 1);
         this.painter.endPaintBatch();
      }
      
      override public function renderArea(eraseRect:Rectangle) : void
      {
         this.painter.startPaintBatch();
         var minRow:int = Math.floor(eraseRect.y / this.tileSize) - 1;
         var maxRow:int = Math.ceil(eraseRect.bottom / this.tileSize);
         var minCol:int = Math.floor(eraseRect.x / this.tileSize) - 1;
         var maxCol:int = Math.ceil(eraseRect.right / this.tileSize);
         if(minRow < 0)
         {
            minRow = 0;
         }
         if(maxRow >= this.tileMap.rows)
         {
            maxRow = this.tileMap.rows - 1;
         }
         if(minCol < 0)
         {
            minCol = 0;
         }
         if(maxCol >= this.tileMap.cols)
         {
            maxCol = this.tileMap.cols - 1;
         }
         this.drawLocal(minRow,minCol,maxRow,maxCol);
         this.painter.endPaintBatch();
      }
      
      private function drawLocal(minRow:int, minCol:int, maxRow:int, maxCol:int) : void
      {
         var tile:LandTile = null;
         var tileRow:Vector.<LandTile> = undefined;
         var r:int = 0;
         var c:int = 0;
         this.tileMap.beginSearch();
         var tiles:Vector.<Vector.<LandTile>> = this.tileMap.getTiles();
         for(r = minRow; r <= maxRow; )
         {
            tileRow = tiles[r];
            for(c = minCol; c <= maxCol; )
            {
               tile = tileRow[c];
               if(tile.type != 0)
               {
                  if(tile.search_id < this.tileMap.cur_search)
                  {
                     tile.drawnBorders = 0;
                     tile.search_id = this.tileMap.cur_search;
                  }
                  if(!(tile.drawnBorders & 1) && (r == minRow || tiles[r - 1][c].type == 0))
                  {
                     this.drawBorder(tile,1,minRow,minCol,maxRow,maxCol);
                  }
                  if(!(tile.drawnBorders & 2) && (c == maxCol || tileRow[c + 1].type == 0))
                  {
                     this.drawBorder(tile,2,minRow,minCol,maxRow,maxCol);
                  }
                  if(!(tile.drawnBorders & 4) && (r == maxRow || tiles[r + 1][c].type == 0))
                  {
                     this.drawBorder(tile,4,minRow,minCol,maxRow,maxCol);
                  }
                  if(!(tile.drawnBorders & 8) && (c == minCol || tileRow[c - 1].type == 0))
                  {
                     this.drawBorder(tile,8,minRow,minCol,maxRow,maxCol);
                  }
               }
               c++;
            }
            r++;
         }
      }
      
      private function drawBorder(startTile:LandTile, startBorder:uint, minRow:int, minCol:int, maxRow:int, maxCol:int) : void
      {
         var nextTile:LandTile = null;
         var nextBorder:uint = 0;
         var nextTileFound:Boolean = false;
         var tile:LandTile = startTile;
         var curBorder:uint = startBorder;
         this.beginBorder(tile,curBorder,this.curPoint);
         do
         {
            tile.drawnBorders |= curBorder;
            nextTileFound = false;
            if(curBorder == 1)
            {
               this.getTopRight(tile,this.nextPoint);
               if(tile.col < maxCol)
               {
                  if(tile.row > minRow)
                  {
                     nextTile = this.tileMap.getTile(tile.row - 1,tile.col + 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 8;
                        nextTileFound = true;
                        if(nextTile.type == tile.type && this.tileMap.canDrawSlope(tile.row - 1,tile.col,-1,1,tile.type))
                        {
                           this.getTopLeft(nextTile,this.nextPoint);
                        }
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row,tile.col + 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 1;
                        nextTileFound = true;
                     }
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 2;
               }
            }
            else if(curBorder == 2)
            {
               this.getBottomRight(tile,this.nextPoint);
               if(tile.row < maxRow && tile.col < maxCol)
               {
                  nextTile = this.tileMap.getTile(tile.row + 1,tile.col + 1);
                  if(nextTile.type != 0)
                  {
                     nextBorder = 1;
                     nextTileFound = true;
                     if(nextTile.type == tile.type && this.tileMap.canDrawSlope(tile.row,tile.col + 1,1,1,tile.type))
                     {
                        this.getTopRight(nextTile,this.nextPoint);
                     }
                  }
               }
               if(!nextTileFound && tile.row < maxRow)
               {
                  nextTile = this.tileMap.getTile(tile.row + 1,tile.col);
                  if(nextTile.type != 0)
                  {
                     nextBorder = 2;
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 4;
               }
            }
            else if(curBorder == 4)
            {
               this.getBottomLeft(tile,this.nextPoint);
               if(tile.row < maxRow && tile.col > minCol)
               {
                  nextTile = this.tileMap.getTile(tile.row + 1,tile.col - 1);
                  if(nextTile.type != 0)
                  {
                     nextBorder = 2;
                     nextTileFound = true;
                     if(nextTile.type == tile.type && this.tileMap.canDrawSlope(tile.row + 1,tile.col,1,-1,tile.type))
                     {
                        this.getBottomRight(nextTile,this.nextPoint);
                     }
                  }
               }
               if(!nextTileFound && tile.col > minCol)
               {
                  nextTile = this.tileMap.getTile(tile.row,tile.col - 1);
                  if(nextTile.type != 0)
                  {
                     nextBorder = 4;
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 8;
               }
            }
            else
            {
               this.getTopLeft(tile,this.nextPoint);
               if(tile.row > minRow && tile.col > minCol)
               {
                  nextTile = this.tileMap.getTile(tile.row - 1,tile.col - 1);
                  if(nextTile.type != 0)
                  {
                     nextBorder = 4;
                     nextTileFound = true;
                     if(nextTile.type == tile.type && this.tileMap.canDrawSlope(tile.row,tile.col - 1,-1,-1,tile.type))
                     {
                        this.getBottomLeft(nextTile,this.nextPoint);
                     }
                  }
               }
               if(!nextTileFound && tile.row > minRow)
               {
                  nextTile = this.tileMap.getTile(tile.row - 1,tile.col);
                  if(nextTile.type != 0)
                  {
                     nextBorder = 8;
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 1;
               }
            }
            this.painter.lineStroke(nextPoint.x,nextPoint.y,curBorder,this.tileSet.getTypeByCode(tile.type) as BuildingTileType);
            tile = nextTile;
            curBorder = nextBorder;
            if(tile.search_id < this.tileMap.cur_search)
            {
               tile.search_id = this.tileMap.cur_search;
               tile.drawnBorders = 0;
            }
         }
         while(tile != startTile || curBorder != startBorder);
      }
      
      private function checkUseSlope(emptyRow:int, emptyCol:int, dr:int, dc:int, tileType:uint) : Boolean
      {
         var r:int = emptyRow + dr;
         if(r < 0 || r >= this.tileMap.rows)
         {
            return true;
         }
         var c:int = emptyCol + dc;
         if(c < 0 || c >= this.tileMap.cols)
         {
            return true;
         }
         if(this.tileMap.getTile(r,c).type != tileType)
         {
            return true;
         }
         r = emptyRow - dr;
         if(r < 0 || r >= this.tileMap.rows)
         {
            return true;
         }
         c = emptyCol - dc;
         if(c < 0 || c >= this.tileMap.cols)
         {
            return true;
         }
         if(this.tileMap.getTile(r,c).type != tileType)
         {
            return true;
         }
         return false;
      }
      
      protected function beginBorder(tile:LandTile, border:uint, p:Point) : void
      {
         if(border == 1)
         {
            if(tile.row > 0 && tile.col > 0 && this.tileMap.getTileType(tile.row - 1,tile.col - 1) == tile.type && this.tileMap.canDrawSlope(tile.row - 1,tile.col,1,1,tile.type))
            {
               this.getTopRight(tile,p);
            }
            else
            {
               this.getTopLeft(tile,p);
            }
         }
         else if(border == 2)
         {
            if(tile.row > 0 && tile.col < tileMap.cols && this.tileMap.getTileType(tile.row - 1,tile.col + 1) == tile.type && this.tileMap.canDrawSlope(tile.row,tile.col + 1,1,-1,tile.type))
            {
               this.getBottomRight(tile,p);
            }
            else
            {
               this.getTopRight(tile,p);
            }
         }
         else if(border == 4)
         {
            if(tile.row < tileMap.rows && tile.col < tileMap.cols && this.tileMap.getTileType(tile.row + 1,tile.col + 1) == tile.type && this.tileMap.canDrawSlope(tile.row + 1,tile.col,-1,-1,tile.type))
            {
               this.getBottomLeft(tile,p);
            }
            else
            {
               this.getBottomRight(tile,p);
            }
         }
         else if(!(tile.row < tileMap.rows && tile.col > 0 && this.tileMap.getTileType(tile.row + 1,tile.col - 1) == tile.type && this.tileMap.canDrawSlope(tile.row,tile.col - 1,-1,1,tile.type)))
         {
            this.getBottomLeft(tile,p);
         }
         this.painter.startStroke(p.x,p.y);
      }
      
      override public function setRenderContext(rc:RenderContext) : void
      {
         this.painter.setRenderContext(rc);
      }
      
      public function set drawHits(b:Boolean) : void
      {
         this.painter.drawHits = b;
      }
      
      public function set innerLineSize(s:Number) : void
      {
         this.painter.innerLineSize = s;
      }
      
      public function set outerLineSize(s:Number) : void
      {
         this.painter.outerLineSize = s;
      }
      
      public function set outerLineColor(s:int) : void
      {
         this.painter.outerLineColor = s;
      }
      
      private function getTopLeft(tile:LandTile, p:Point) : void
      {
         p.x = tile.col * this.tileSize;
         p.y = tile.row * this.tileSize;
      }
      
      private function getTopRight(tile:LandTile, p:Point) : void
      {
         p.x = (tile.col + 1) * this.tileSize;
         p.y = tile.row * this.tileSize;
      }
      
      private function getBottomLeft(tile:LandTile, p:Point) : void
      {
         p.x = tile.col * this.tileSize;
         p.y = (tile.row + 1) * this.tileSize;
      }
      
      private function getBottomRight(tile:LandTile, p:Point) : void
      {
         p.x = (tile.col + 1) * this.tileSize;
         p.y = (tile.row + 1) * this.tileSize;
      }
   }
}

