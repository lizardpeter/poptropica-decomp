package game.scenes.lands.shared.tileLib.renderers
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.painters.OutlinePainter;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   
   public class TerrainOutliner extends MapRenderer
   {
      
      protected var curPoint:Point;
      
      protected var nextPoint:Point;
      
      private var painter:OutlinePainter;
      
      private var tileSet:TileSet;
      
      public function TerrainOutliner(tmap:TileMap, rc:RenderContext)
      {
         super(tmap,rc);
         this.tileSet = tmap.tileSet;
         this.curPoint = new Point();
         this.nextPoint = new Point();
         this.painter = new OutlinePainter(rc);
      }
      
      override public function render() : void
      {
         this.painter.startPaintBatch();
         this.drawLocal(0,0,this.tileMap.rows - 1,this.tileMap.cols - 1);
         this.painter.endTerrainPaint();
         this.painter.endPaintBatch();
      }
      
      override public function renderArea(eraseRect:Rectangle) : void
      {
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
         this.painter.startPaintBatch();
         this.drawLocal(minRow,minCol,maxRow,maxCol);
         this.painter.endTerrainPaint();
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
                  if(!(tile.drawnBorders & 2) && (c == maxCol || tileRow[c + 1].type == 0))
                  {
                     this.drawBoundedBorder(tile,2,minRow,minCol,maxRow,maxCol);
                  }
                  if(!(tile.drawnBorders & 8) && (c == minCol || tileRow[c - 1].type == 0))
                  {
                     this.drawBoundedBorder(tile,8,minRow,minCol,maxRow,maxCol);
                  }
                  if(!(tile.drawnBorders & 1) && (r == minRow || tiles[r - 1][c].type == 0))
                  {
                     this.drawBoundedBorder(tile,1,minRow,minCol,maxRow,maxCol);
                  }
                  if(!(tile.drawnBorders & 4) && (r == maxRow || tiles[r + 1][c].type == 0))
                  {
                     this.drawBoundedBorder(tile,4,minRow,minCol,maxRow,maxCol);
                  }
               }
               c++;
            }
            r++;
         }
      }
      
      private function drawBoundedBorder(startTile:LandTile, startBorder:uint, minRow:int, minCol:int, maxRow:int, maxCol:int) : void
      {
         var nextTile:LandTile = null;
         var nextBorder:uint = 0;
         var nextTileFound:Boolean = false;
         var tile:LandTile = startTile;
         var curBorder:uint = startBorder;
         this.computeBorderStart(tile,curBorder);
         do
         {
            tile.drawnBorders |= curBorder;
            nextTileFound = false;
            if(curBorder == 1)
            {
               if(tile.col < maxCol)
               {
                  if(tile.row > minRow)
                  {
                     nextTile = this.tileMap.getTile(tile.row - 1,tile.col + 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 8;
                        this.getLeftPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row,tile.col + 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 1;
                        this.getTopPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 2;
                  this.getRightPoint(nextTile,this.nextPoint);
               }
            }
            else if(curBorder == 2)
            {
               if(tile.row < maxRow)
               {
                  if(tile.col < maxCol)
                  {
                     nextTile = this.tileMap.getTile(tile.row + 1,tile.col + 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 1;
                        this.getTopPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row + 1,tile.col);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 2;
                        this.getRightPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 4;
                  this.getBottomPoint(nextTile,this.nextPoint);
               }
            }
            else if(curBorder == 4)
            {
               if(tile.col > minCol)
               {
                  if(tile.row < maxRow)
                  {
                     nextTile = this.tileMap.getTile(tile.row + 1,tile.col - 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 2;
                        this.getRightPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row,tile.col - 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 4;
                        this.getBottomPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 8;
                  this.getLeftPoint(nextTile,this.nextPoint);
               }
            }
            else
            {
               if(tile.row > minRow)
               {
                  if(tile.col > minCol)
                  {
                     nextTile = this.tileMap.getTile(tile.row - 1,tile.col - 1);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 4;
                        this.getBottomPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row - 1,tile.col);
                     if(nextTile.type != 0)
                     {
                        nextBorder = 8;
                        this.getLeftPoint(nextTile,this.nextPoint);
                        nextTileFound = true;
                     }
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 1;
                  this.getTopPoint(nextTile,this.nextPoint);
               }
            }
            curBorder |= nextBorder;
            this.painter.curveStroke(this.curPoint,(this.nextPoint.x + this.curPoint.x) / 2,(this.nextPoint.y + this.curPoint.y) / 2,curBorder,this.tileSet.getTypeByCode(tile.type));
            this.curPoint.x = this.nextPoint.x;
            this.curPoint.y = this.nextPoint.y;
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
      
      private function computeBorderStart(tile:LandTile, curBorder:uint) : void
      {
         var nextTile:LandTile = null;
         var nextBorder:uint = 0;
         if(curBorder & 1)
         {
            this.getTopPoint(tile,this.curPoint);
         }
         else if(curBorder & 2)
         {
            this.getRightPoint(tile,this.curPoint);
         }
         else if(curBorder & 4)
         {
            this.getBottomPoint(tile,this.curPoint);
         }
         else
         {
            this.getLeftPoint(tile,this.curPoint);
         }
         if(curBorder == 1)
         {
            nextTile = this.tileMap.getTile(tile.row - 1,tile.col - 1);
            if(nextTile != null && nextTile.type != 0)
            {
               nextBorder = 2;
               this.getRightPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row,tile.col - 1);
               if(nextTile != null && nextTile.type != 0)
               {
                  nextBorder = 1;
                  this.getTopPoint(nextTile,this.nextPoint);
               }
               else
               {
                  nextTile = tile;
                  nextBorder = 8;
                  this.getLeftPoint(nextTile,this.nextPoint);
               }
            }
         }
         else if(curBorder == 2)
         {
            nextTile = this.tileMap.getTile(tile.row - 1,tile.col + 1);
            if(nextTile != null && nextTile.type != 0)
            {
               nextBorder = 4;
               this.getBottomPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row - 1,tile.col);
               if(nextTile != null && nextTile.type != 0)
               {
                  nextBorder = 2;
                  this.getRightPoint(nextTile,this.nextPoint);
               }
               else
               {
                  nextTile = tile;
                  nextBorder = 1;
                  this.getTopPoint(nextTile,this.nextPoint);
               }
            }
         }
         else if(curBorder == 4)
         {
            nextTile = this.tileMap.getTile(tile.row + 1,tile.col + 1);
            if(nextTile != null && nextTile.type != 0)
            {
               nextBorder = 8;
               this.getLeftPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row,tile.col + 1);
               if(nextTile != null && nextTile.type != 0)
               {
                  nextBorder = 4;
                  this.getBottomPoint(nextTile,this.nextPoint);
               }
               else
               {
                  nextTile = tile;
                  nextBorder = 2;
                  this.getRightPoint(nextTile,this.nextPoint);
               }
            }
         }
         else
         {
            nextTile = this.tileMap.getTile(tile.row + 1,tile.col - 1);
            if(nextTile != null && nextTile.type != 0)
            {
               nextBorder = 1;
               this.getTopPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row + 1,tile.col);
               if(nextTile != null && nextTile.type != 0)
               {
                  nextBorder = 8;
                  this.getLeftPoint(nextTile,this.nextPoint);
               }
               else
               {
                  nextTile = tile;
                  nextBorder = 4;
                  this.getBottomPoint(nextTile,this.nextPoint);
               }
            }
         }
         this.painter.startStroke((this.nextPoint.x + this.curPoint.x) / 2,(this.nextPoint.y + this.curPoint.y) / 2);
      }
      
      private function getTopPoint(tile:LandTile, p:Point) : void
      {
         p.x = (tile.col + 0.5) * this.tileSize + tile.tileDataX;
         p.y = tile.row * this.tileSize + tile.tileDataY;
      }
      
      private function getRightPoint(tile:LandTile, p:Point) : void
      {
         p.x = (tile.col + 1) * this.tileSize + tile.tileDataX;
         p.y = (tile.row + 0.5) * this.tileSize + tile.tileDataY;
      }
      
      private function getBottomPoint(tile:LandTile, p:Point) : void
      {
         p.x = (tile.col + 0.5) * this.tileSize + tile.tileDataX;
         p.y = (tile.row + 1) * this.tileSize + tile.tileDataY;
      }
      
      private function getLeftPoint(tile:LandTile, p:Point) : void
      {
         p.x = tile.col * this.tileSize + tile.tileDataX;
         p.y = (tile.row + 0.5) * this.tileSize + tile.tileDataY;
      }
      
      private function getDrawPoint(tile:LandTile, side:uint, p:Point) : void
      {
         if(side == 1)
         {
            p.x = (tile.col + 0.5) * this.tileSize;
            p.y = tile.row * this.tileSize;
         }
         else if(side == 2)
         {
            p.x = (tile.col + 1) * this.tileSize;
            p.y = (tile.row + 0.5) * this.tileSize;
         }
         else if(side == 4)
         {
            p.x = (tile.col + 0.5) * this.tileSize;
            p.y = (tile.row + 1) * this.tileSize;
         }
         else
         {
            p.x = tile.col * this.tileSize;
            p.y = (tile.row + 0.5) * this.tileSize;
         }
      }
      
      public function set strokeSize(s:Number) : void
      {
         this.painter.strokeSize = s;
      }
      
      override public function setRenderContext(rc:RenderContext) : void
      {
         this.painter.setRenderContext(rc);
      }
      
      public function getPainter() : OutlinePainter
      {
         return this.painter;
      }
      
      public function setPainter(p:OutlinePainter) : void
      {
         this.painter = p;
      }
   }
}

