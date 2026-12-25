package game.scenes.lands.shared.tileLib.renderers
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class BuildingRenderer extends MapRenderer
   {
      
      private var tileTypes:Vector.<TileType>;
      
      private var curTileCode:uint;
      
      private var curTileType:TileType;
      
      private var curPoint:Point;
      
      private var nextPoint:Point;
      
      private var drawHits:Boolean;
      
      private var viewPane:Shape;
      
      private var hitPane:Shape;
      
      private var viewGraphics:Graphics;
      
      private var hitGraphics:Graphics;
      
      private var nextTileType:TileType;
      
      private var curTypeIndex:int;
      
      private var nextTypeIndex:int;
      
      public function BuildingRenderer(tmap:TileMap, rc:RenderContext)
      {
         super(tmap);
         this.drawHits = tmap.drawHits && rc.drawHits;
         this.tileTypes = this.tileSet.tileTypes;
         this.curPoint = new Point();
         this.nextPoint = new Point();
         this.setRenderContext(rc);
      }
      
      override public function prepareTemplate(templateMap:TileMap, templateView:BitmapData) : void
      {
         this.tileMap = templateMap;
         this.drawHits = false;
      }
      
      override public function render() : void
      {
         this.beginRender();
         this.nextTypeIndex = this.tileTypes.length - 1;
         do
         {
            this.beginTileType(this.nextTypeIndex);
            this.nextTypeIndex = -1;
            this.drawLocal(0,0,this.tileMap.rows - 1,this.tileMap.cols - 1);
            this.endTileType();
         }
         while(nextTypeIndex >= 0);
         this.copyToBitmaps();
      }
      
      private function updateTypeIndex(type:uint) : void
      {
         var i:int = 0;
         for(i = this.nextTypeIndex + 1; i < this.curTypeIndex; )
         {
            if(this.tileTypes[i].type == type)
            {
               this.nextTypeIndex = i;
            }
            i++;
         }
      }
      
      override public function renderArea(eraseRect:Rectangle) : void
      {
         this.beginRender();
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
         this.nextTypeIndex = this.tileTypes.length - 1;
         do
         {
            this.beginTileType(this.nextTypeIndex);
            this.nextTypeIndex = -1;
            this.drawLocal(minRow,minCol,maxRow,maxCol);
            this.endTileType();
         }
         while(nextTypeIndex >= 0);
         this.copyToBitmaps();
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
                  if(tile.type != this.curTileCode)
                  {
                     this.updateTypeIndex(tile.type);
                  }
                  else
                  {
                     if(tile.search_id < this.tileMap.cur_search)
                     {
                        tile.drawnBorders = 0;
                        tile.search_id = this.tileMap.cur_search;
                     }
                     if(!(tile.drawnBorders & 1) && (r == minRow || tiles[r - 1][c].type != this.curTileCode))
                     {
                        this.drawBorder(tile,1,minRow,minCol,maxRow,maxCol);
                     }
                     if(!(tile.drawnBorders & 2) && (c == maxCol || tileRow[c + 1].type != this.curTileCode))
                     {
                        this.drawBorder(tile,2,minRow,minCol,maxRow,maxCol);
                     }
                     if(!(tile.drawnBorders & 4) && (r == maxRow || tiles[r + 1][c].type != this.curTileCode))
                     {
                        this.drawBorder(tile,4,minRow,minCol,maxRow,maxCol);
                     }
                     if(!(tile.drawnBorders & 8) && (c == minCol || tileRow[c - 1].type != this.curTileCode))
                     {
                        this.drawBorder(tile,8,minRow,minCol,maxRow,maxCol);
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
                     if(nextTile.type == this.curTileCode)
                     {
                        nextTileFound = true;
                        nextBorder = 8;
                        if(this.tileMap.canDrawSlope(tile.row - 1,tile.col,-1,1,this.curTileCode))
                        {
                           this.getTopLeft(nextTile,this.nextPoint);
                        }
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row,tile.col + 1);
                     if(nextTile.type == this.curTileCode)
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
               if(tile.row < maxRow)
               {
                  if(tile.col < maxCol)
                  {
                     nextTile = this.tileMap.getTile(tile.row + 1,tile.col + 1);
                     if(nextTile.type == this.curTileCode)
                     {
                        curBorder = 1;
                        nextBorder = 1;
                        nextTileFound = true;
                        if(this.tileMap.canDrawSlope(tile.row,tile.col + 1,1,1,this.curTileCode))
                        {
                           this.getTopRight(nextTile,this.nextPoint);
                        }
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row + 1,tile.col);
                     if(nextTile.type == this.curTileCode)
                     {
                        nextBorder = 2;
                        nextTileFound = true;
                     }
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
               if(tile.col > minCol)
               {
                  if(tile.row < maxRow)
                  {
                     nextTile = this.tileMap.getTile(tile.row + 1,tile.col - 1);
                     if(nextTile.type == this.curTileCode)
                     {
                        nextBorder = 2;
                        nextTileFound = true;
                        if(this.tileMap.canDrawSlope(tile.row + 1,tile.col,1,-1,this.curTileCode))
                        {
                           this.getBottomRight(nextTile,this.nextPoint);
                        }
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row,tile.col - 1);
                     if(nextTile.type == this.curTileCode)
                     {
                        nextBorder = 4;
                        nextTileFound = true;
                     }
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
               if(tile.row > minRow)
               {
                  if(tile.col > minCol)
                  {
                     nextTile = this.tileMap.getTile(tile.row - 1,tile.col - 1);
                     if(nextTile.type == this.curTileCode)
                     {
                        nextBorder = 4;
                        nextTileFound = true;
                        if(this.tileMap.canDrawSlope(tile.row,tile.col - 1,-1,-1,this.curTileCode))
                        {
                           this.getBottomLeft(nextTile,this.nextPoint);
                        }
                     }
                  }
                  if(!nextTileFound)
                  {
                     nextTile = this.tileMap.getTile(tile.row - 1,tile.col);
                     if(nextTile.type == this.curTileCode)
                     {
                        nextBorder = 8;
                        nextTileFound = true;
                     }
                  }
               }
               if(!nextTileFound)
               {
                  nextTile = tile;
                  nextBorder = 1;
               }
            }
            this.drawTileEdge(curBorder);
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
      
      protected function drawTileEdge(tileBorder:uint) : void
      {
         if(this.drawHits && this.curTileType.drawHits)
         {
            if(!this.curTileType.drawHits)
            {
               this.hitGraphics.lineStyle(0,0,0);
            }
            else if(tileBorder == 1)
            {
               this.hitGraphics.lineStyle(this.curTileType.hitLineSize,this.curTileType.hitGroundColor);
            }
            else if(tileBorder == 2 || tileBorder == 8)
            {
               this.hitGraphics.lineStyle(this.curTileType.hitLineSize,this.curTileType.hitWallColor);
            }
            else
            {
               this.hitGraphics.lineStyle(this.curTileType.hitLineSize,this.curTileType.hitCeilingColor);
            }
            this.hitGraphics.lineTo(this.nextPoint.x,this.nextPoint.y);
         }
         this.viewGraphics.lineTo(this.nextPoint.x,this.nextPoint.y);
      }
      
      protected function beginTileType(typeIndex:int) : void
      {
         var type:TileType = this.curTileType = this.tileTypes[typeIndex];
         this.curTileCode = type.type;
         this.curTypeIndex = typeIndex;
         this.viewGraphics.beginBitmapFill(type.viewBitmapFill);
         this.viewGraphics.lineStyle(0,0,0);
         if(this.drawHits && type.drawHits)
         {
            this.hitGraphics.beginFill(type.hitGroundColor);
         }
      }
      
      protected function endTileType() : void
      {
         this.viewGraphics.endFill();
         if(this.drawHits && this.curTileType.drawHits)
         {
            this.hitGraphics.endFill();
         }
      }
      
      protected function beginRender() : void
      {
         if(this.drawHits)
         {
            this.hitGraphics.clear();
         }
         this.viewGraphics.clear();
      }
      
      private function checkUseSlope(emptyRow:int, emptyCol:int, dr:int, dc:int) : Boolean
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
         if(this.tileMap.getTile(r,c).type != this.curTileCode)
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
         if(this.tileMap.getTile(r,c).type != this.curTileCode)
         {
            return true;
         }
         return false;
      }
      
      protected function copyToBitmaps() : void
      {
         this.renderContext.viewBitmap.draw(this.viewPane,this.renderContext.viewMatrix,null,null,this.renderContext.viewPaintRect);
         if(this.drawHits)
         {
            this.renderContext.hitBitmap.draw(this.hitPane,this.renderContext.hitMatrix,null,null,this.renderContext.hitPaintRect);
         }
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
         this.viewGraphics.moveTo(p.x,p.y);
         if(this.drawHits)
         {
            this.hitGraphics.moveTo(p.x,p.y);
         }
      }
      
      override public function setRenderContext(rc:RenderContext) : void
      {
         this.renderContext = rc;
         this.viewPane = rc.viewFillPane;
         this.viewGraphics = rc.viewGraphics;
         this.hitPane = rc.hitPane;
         this.hitGraphics = rc.hitGraphics;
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

