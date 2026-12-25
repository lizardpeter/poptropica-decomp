package game.scenes.lands.shared.tileLib.renderers
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.painters.TerrainPainter;
   import game.scenes.lands.shared.tileLib.tileTypes.TerrainTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TreeRenderer extends MapRenderer
   {
      
      protected var curPoint:Point;
      
      protected var nextPoint:Point;
      
      private var painter:TerrainPainter;
      
      private var tileTypes:Vector.<TileType>;
      
      private var curType:uint;
      
      public var sortDetails:Boolean = false;
      
      private var areaTiles:uint;
      
      public function TreeRenderer(tmap:TileMap, rc:RenderContext, randMap:RandomMap)
      {
         super(tmap,rc);
         this.tileTypes = this.tileSet.tileTypes;
         this.curPoint = new Point();
         this.nextPoint = new Point();
         this.painter = new TerrainPainter(tmap.drawHits,rc,randMap);
         this.painter.sortDetails = this.sortDetails;
      }
      
      override public function render() : void
      {
         var terrain:TerrainTileType = null;
         var i:int = 0;
         this.painter.startPaintBatch();
         this.areaTiles = 4294967295;
         for(i = this.tileTypes.length - 1; i >= 0; )
         {
            terrain = this.tileTypes[i] as TerrainTileType;
            if(!(terrain == null || (this.areaTiles & terrain.type) == 0))
            {
               this.curType = terrain.type;
               this.painter.startPaintType(terrain);
               this.areaTiles = 0;
               this.drawLocal(0,0,this.tileMap.rows - 1,this.tileMap.cols - 1);
               this.painter.endPaintType();
               if(this.areaTiles == 0)
               {
                  break;
               }
            }
            i--;
         }
         this.painter.endPaintBatch();
      }
      
      override public function renderArea(eraseRect:Rectangle) : void
      {
         var terrain:TerrainTileType = null;
         var i:int = 0;
         this.painter.startPaintBatch();
         var minRow:int = Math.floor(eraseRect.y / this.tileSize) - 2;
         var maxRow:int = Math.ceil(eraseRect.bottom / this.tileSize) + 1;
         var minCol:int = Math.floor(eraseRect.x / this.tileSize) - 2;
         var maxCol:int = Math.ceil(eraseRect.right / this.tileSize) + 1;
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
         this.areaTiles = 4294967295;
         for(i = this.tileTypes.length - 1; i >= 0; )
         {
            terrain = this.tileTypes[i] as TerrainTileType;
            if(terrain != null)
            {
               if((this.areaTiles & terrain.type) != 0)
               {
                  this.curType = terrain.type;
                  this.painter.startPaintType(terrain);
                  this.areaTiles = 0;
                  this.drawLocal(minRow,minCol,maxRow,maxCol);
                  this.painter.endPaintType();
                  if(this.areaTiles == 0)
                  {
                     break;
                  }
               }
            }
            i--;
         }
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
                  if(!(tile.type & this.curType))
                  {
                     this.areaTiles |= tile.type;
                  }
                  else
                  {
                     if(tile.search_id < this.tileMap.cur_search)
                     {
                        this.areaTiles |= tile.type;
                        tile.drawnBorders = 0;
                        tile.search_id = this.tileMap.cur_search;
                     }
                     if(!(tile.drawnBorders & 2) && (c == maxCol || !(tileRow[c + 1].type & this.curType)))
                     {
                        this.drawBorder(tile,2,minRow,minCol,maxRow,maxCol);
                     }
                     if(!(tile.drawnBorders & 8) && (c == minCol || !(tileRow[c - 1].type & this.curType)))
                     {
                        this.drawBorder(tile,8,minRow,minCol,maxRow,maxCol);
                     }
                     if(!(tile.drawnBorders & 1) && (r == minRow || !(tiles[r - 1][c].type & this.curType)))
                     {
                        this.drawBorder(tile,1,minRow,minCol,maxRow,maxCol);
                     }
                     if(!(tile.drawnBorders & 4) && (r == maxRow || !(tiles[r + 1][c].type & this.curType)))
                     {
                        this.drawBorder(tile,4,minRow,minCol,maxRow,maxCol);
                     }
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
         this.computeBorderStart(tile,curBorder);
         do
         {
            tile.drawnBorders |= curBorder;
            nextTileFound = false;
            if(curBorder == 1)
            {
               if(tile.row > minRow && tile.col < maxCol)
               {
                  nextTile = this.tileMap.getTile(tile.row - 1,tile.col + 1);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 8;
                     this.getLeftPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound && tile.col < maxCol)
               {
                  nextTile = this.tileMap.getTile(tile.row,tile.col + 1);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 1;
                     this.getTopPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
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
               if(tile.row < maxRow && tile.col < maxCol)
               {
                  nextTile = this.tileMap.getTile(tile.row + 1,tile.col + 1);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 1;
                     this.getTopPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound && tile.row < maxRow)
               {
                  nextTile = this.tileMap.getTile(tile.row + 1,tile.col);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 2;
                     this.getRightPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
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
               if(tile.row < maxRow && tile.col > minCol)
               {
                  nextTile = this.tileMap.getTile(tile.row + 1,tile.col - 1);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 2;
                     this.getRightPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound && tile.col > minCol)
               {
                  nextTile = this.tileMap.getTile(tile.row,tile.col - 1);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 4;
                     this.getBottomPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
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
               if(tile.row > minRow && tile.col > minCol)
               {
                  nextTile = this.tileMap.getTile(tile.row - 1,tile.col - 1);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 4;
                     this.getBottomPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound && tile.row > minRow)
               {
                  nextTile = this.tileMap.getTile(tile.row - 1,tile.col);
                  if(nextTile.type & this.curType)
                  {
                     nextBorder = 8;
                     this.getLeftPoint(nextTile,this.nextPoint);
                     nextTileFound = true;
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 1;
                  this.getTopPoint(nextTile,this.nextPoint);
               }
            }
            this.renderContext.curTile = tile;
            this.painter.curveStroke(this.curPoint,(this.nextPoint.x + this.curPoint.x) / 2,(this.nextPoint.y + this.curPoint.y) / 2,curBorder | nextBorder,tile.row == maxRow || tile.row == minRow && minRow != 0 || tile.col == minCol && minCol != 0 || tile.col == maxCol);
            this.curPoint.x = this.nextPoint.x;
            this.curPoint.y = this.nextPoint.y;
            tile = nextTile;
            curBorder = nextBorder;
            if(tile.search_id < this.tileMap.cur_search)
            {
               this.areaTiles |= tile.type;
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
            if(nextTile != null && nextTile.type & this.curType)
            {
               nextBorder = 2;
               this.getRightPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row,tile.col - 1);
               if(nextTile != null && nextTile.type & this.curType)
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
            if(nextTile != null && nextTile.type & this.curType)
            {
               nextBorder = 4;
               this.getBottomPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row - 1,tile.col);
               if(nextTile != null && nextTile.type & this.curType)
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
            if(nextTile != null && nextTile.type & this.curType)
            {
               nextBorder = 8;
               this.getLeftPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row,tile.col + 1);
               if(nextTile != null && nextTile.type & this.curType)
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
            if(nextTile != null && nextTile.type & this.curType)
            {
               nextBorder = 1;
               this.getTopPoint(nextTile,this.nextPoint);
            }
            else
            {
               nextTile = this.tileMap.getTile(tile.row + 1,tile.col);
               if(nextTile != null && nextTile.type == this.curType)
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
      
      override public function setRenderContext(context:RenderContext) : void
      {
         super.setRenderContext(context);
         this.painter.setRenderContext(context);
      }
      
      public function set drawOutlines(b:Boolean) : void
      {
         this.painter.drawOutlines = b;
      }
      
      public function getPainter() : TerrainPainter
      {
         return this.painter;
      }
      
      public function setPainter(p:TerrainPainter) : void
      {
         this.painter = p;
      }
   }
}

