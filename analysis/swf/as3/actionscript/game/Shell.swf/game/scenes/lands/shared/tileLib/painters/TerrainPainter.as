package game.scenes.lands.shared.tileLib.painters
{
   import flash.filters.DropShadowFilter;
   import flash.geom.Point;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   import game.scenes.lands.shared.tileLib.tileTypes.TerrainTileType;
   
   public class TerrainPainter extends BasePainter
   {
      
      private var curTerrain:TerrainTileType;
      
      private var prevAnchor:Point;
      
      private var nextAnchor:Point;
      
      private var hiliteFilter:DropShadowFilter;
      
      private var filterArray:Array;
      
      private var detailer:LandDetailer;
      
      private var _drawOutlines:Boolean = false;
      
      public function TerrainPainter(drawHits:Boolean, rc:RenderContext, randMap:RandomMap)
      {
         this._drawHits = drawHits && rc.drawHits;
         this.detailer = new LandDetailer(randMap);
         this.initPaintVars();
         super(rc);
      }
      
      private function initPaintVars() : void
      {
         this.prevAnchor = new Point();
         this.nextAnchor = new Point();
         this.hiliteFilter = new DropShadowFilter(4,90,16777215,1,0,0,1,2,true);
         this.filterArray = [this.hiliteFilter];
      }
      
      private function computeLineColors(borders:uint, ctrlPt:Point) : void
      {
         var slope:Number = this.nextAnchor.x - this.prevAnchor.x;
         if(borders & 4)
         {
            if(this.renderContext.drawHits)
            {
               if(borders & 0x10)
               {
                  this.renderContext.hitGraphics.lineStyle(this.curTerrain.hitLineSize,this.curTerrain.hitWallColor);
               }
               else
               {
                  this.renderContext.hitGraphics.lineStyle(this.curTerrain.hitLineSize,this.curTerrain.hitCeilingColor);
               }
            }
            this.detailer.makeBottomDetails(this.prevAnchor,ctrlPt,this.nextAnchor);
         }
         else if(Math.abs(slope) < 1)
         {
            if(this.renderContext.drawHits)
            {
               this.renderContext.hitGraphics.lineStyle(this.curTerrain.hitLineSize,this.curTerrain.hitWallColor);
            }
            this.detailer.makeSideDetails(this.prevAnchor,ctrlPt,this.nextAnchor);
         }
         else
         {
            slope = (this.nextAnchor.y - this.prevAnchor.y) / slope;
            if(Math.abs(slope) < this.curTerrain.WallSlope)
            {
               if(this.renderContext.drawHits)
               {
                  this.renderContext.hitGraphics.lineStyle(this.curTerrain.hitLineSize,this.curTerrain.hitGroundColor);
               }
               this.detailer.makeTopDetails(this.prevAnchor,ctrlPt,this.nextAnchor);
            }
            else
            {
               if(this.renderContext.drawHits)
               {
                  this.renderContext.hitGraphics.lineStyle(this.curTerrain.hitLineSize,this.curTerrain.hitWallColor);
               }
               this.detailer.makeSideDetails(this.prevAnchor,ctrlPt,this.nextAnchor);
            }
         }
      }
      
      public function startPaintBatch() : void
      {
         this.renderContext.viewGraphics.clear();
         if(this._drawOutlines)
         {
            this.renderContext.viewStrokeGraphics.clear();
         }
         if(this._drawHits)
         {
            this.renderContext.hitGraphics.clear();
         }
      }
      
      public function startPaintType(terrain:TerrainTileType) : void
      {
         this.curTerrain = terrain;
         if(terrain.viewBitmapFill)
         {
            this.renderContext.viewGraphics.beginBitmapFill(terrain.viewBitmapFill);
         }
         else
         {
            this.renderContext.viewGraphics.lineStyle(NaN);
            this.renderContext.viewGraphics.beginFill(0);
         }
         if(this._drawOutlines)
         {
            this.renderContext.viewStrokeGraphics.lineStyle(terrain.viewLineSize,terrain.viewLineColor,terrain.viewLineAlpha);
         }
         this.detailer.setDetailClips(terrain.details);
         if(terrain.useHilite)
         {
            this.hiliteFilter.alpha = terrain.hiliteAlpha;
            this.hiliteFilter.angle = terrain.hiliteAngle;
            this.hiliteFilter.distance = terrain.hiliteSize;
            this.renderContext.viewFillPane.filters = this.filterArray;
         }
         if(this._drawHits && terrain.drawHits)
         {
            if(terrain.fillHits)
            {
               this.renderContext.hitGraphics.beginFill(terrain.hitGroundColor);
            }
         }
      }
      
      public function endPaintType() : void
      {
         this.renderContext.viewGraphics.endFill();
         if(this._drawHits && this.curTerrain.drawHits && this.curTerrain.fillHits)
         {
            this.renderContext.hitGraphics.endFill();
         }
         this.renderContext.viewBitmap.draw(this.renderContext.viewFillPane,this.renderContext.viewMatrix,null,null,this.renderContext.viewPaintRect);
         if(this.drawOutlines)
         {
            this.renderContext.viewBitmap.draw(this.renderContext.viewStrokePane,this.renderContext.viewMatrix,null,null,this.renderContext.viewPaintRect);
            this.renderContext.viewStrokeGraphics.clear();
         }
         this.detailer.drawDetails(this.renderContext.viewBitmap,this.renderContext.viewMatrix,this.renderContext.viewPaintRect);
         this.renderContext.viewGraphics.clear();
         this.renderContext.viewFillPane.filters = this.renderContext.emptyFilters;
      }
      
      public function endPaintBatch() : void
      {
         if(this._drawHits)
         {
            this.renderContext.hitBitmap.draw(this.renderContext.hitPane,this.renderContext.hitMatrix,null,null,this.renderContext.hitPaintRect);
         }
      }
      
      public function startStroke(startX:Number, startY:Number) : void
      {
         this.prevAnchor.x = startX;
         this.prevAnchor.y = startY;
         if(this._drawOutlines)
         {
            this.renderContext.viewStrokeGraphics.moveTo(startX,startY);
         }
         this.renderContext.viewGraphics.moveTo(startX,startY);
         if(this._drawHits && this.curTerrain.drawHits)
         {
            this.renderContext.hitGraphics.moveTo(startX,startY);
         }
      }
      
      public function curveStroke(ctrlPt:Point, nextX:Number, nextY:Number, tileBorders:uint, fakeEdge:Boolean = false) : void
      {
         this.renderContext.viewGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         if(this._drawOutlines)
         {
            this.renderContext.viewStrokeGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         }
         if(!fakeEdge)
         {
            this.nextAnchor.x = nextX;
            this.nextAnchor.y = nextY;
            this.computeLineColors(tileBorders,ctrlPt);
         }
         if(this._drawHits && this.curTerrain.drawHits)
         {
            this.renderContext.hitGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         }
         this.prevAnchor.x = nextX;
         this.prevAnchor.y = nextY;
      }
      
      public function lineStroke(nextX:Number, nextY:Number, tileBorders:uint, fakeEdge:Boolean = false) : void
      {
         if(this._drawOutlines)
         {
            this.renderContext.viewGraphics.lineTo(nextX,nextY);
         }
         if(this._drawHits && this.curTerrain.drawHits)
         {
            this.renderContext.hitGraphics.lineTo(nextX,nextY);
         }
         this.prevAnchor.x = nextX;
         this.prevAnchor.y = nextY;
      }
      
      override public function setRenderContext(rc:RenderContext) : void
      {
         this.renderContext = rc;
         this.detailer.renderContext = rc;
      }
      
      public function set sortDetails(b:Boolean) : void
      {
         this.detailer.sortDetails = b;
      }
      
      public function set drawOutlines(b:Boolean) : void
      {
         this._drawOutlines = b;
      }
      
      public function get drawOutlines() : Boolean
      {
         return this._drawOutlines;
      }
   }
}

