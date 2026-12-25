package game.scenes.lands.shared.tileLib.painters
{
   import flash.geom.Point;
   import game.scenes.lands.shared.tileLib.tileTypes.TerrainTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class OutlinePainter extends BasePainter
   {
      
      private var prevAnchor:Point;
      
      private var nextAnchor:Point;
      
      public var strokeSize:int = 4;
      
      private var curTileType:TileType;
      
      public function OutlinePainter(rc:RenderContext)
      {
         super(rc);
         this.initPaintVars();
      }
      
      private function initPaintVars() : void
      {
         this.prevAnchor = new Point();
         this.nextAnchor = new Point();
      }
      
      private function computeLineColors(tileType:TerrainTileType, borders:uint, ctrlPt:Point) : void
      {
         var slope:Number = this.nextAnchor.x - this.prevAnchor.x;
         if(borders & 4)
         {
            this.renderContext.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitCeilingColor);
         }
         else if(Math.abs(slope) < 1)
         {
            this.renderContext.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitWallColor);
         }
         else
         {
            slope = (this.nextAnchor.y - this.prevAnchor.y) / slope;
            if(Math.abs(slope) < tileType.WallSlope)
            {
               this.renderContext.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitGroundColor);
            }
            else
            {
               this.renderContext.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitWallColor);
            }
         }
      }
      
      public function startPaintBatch() : void
      {
         this.renderContext.viewStrokeGraphics.clear();
         this.curTileType = null;
         if(this._drawHits)
         {
            this.renderContext.hitGraphics.clear();
         }
      }
      
      public function endTerrainPaint() : void
      {
         this.renderContext.viewBitmap.draw(this.renderContext.viewStrokePane,this.renderContext.viewMatrix,null,null,this.renderContext.viewPaintRect);
         this.renderContext.viewStrokeGraphics.clear();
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
         this.renderContext.viewStrokeGraphics.moveTo(startX,startY);
         if(this._drawHits)
         {
            this.renderContext.hitGraphics.moveTo(startX,startY);
         }
      }
      
      public function curveStroke(ctrlPt:Point, nextX:Number, nextY:Number, tileBorders:uint, tileType:TileType) : void
      {
         if(tileType != this.curTileType)
         {
            this.renderContext.viewStrokeGraphics.lineStyle(this.strokeSize,tileType.viewLineColor,tileType.viewLineAlpha);
            this.curTileType = tileType;
         }
         this.renderContext.viewStrokeGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         if(this._drawHits)
         {
            this.renderContext.hitGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         }
         this.prevAnchor.x = nextX;
         this.prevAnchor.y = nextY;
      }
      
      public function lineStroke(nextX:Number, nextY:Number, tileBorders:uint, tileType:TileType) : void
      {
         if(tileType != this.curTileType)
         {
            this.renderContext.viewStrokeGraphics.lineStyle(this.strokeSize,tileType.viewLineColor,tileType.viewLineAlpha);
            this.curTileType = tileType;
         }
         this.renderContext.viewStrokeGraphics.lineTo(nextX,nextY);
         if(this._drawHits)
         {
            this.renderContext.hitGraphics.lineTo(nextX,nextY);
         }
         this.prevAnchor.x = nextX;
         this.prevAnchor.y = nextY;
      }
   }
}

