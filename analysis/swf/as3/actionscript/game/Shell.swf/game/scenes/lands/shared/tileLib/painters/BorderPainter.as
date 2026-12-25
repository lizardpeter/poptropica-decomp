package game.scenes.lands.shared.tileLib.painters
{
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import game.scenes.lands.shared.tileLib.tileTypes.BuildingTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class BorderPainter extends BasePainter
   {
      
      private var outStrokePane:Shape;
      
      private var outStrokeGraphics:Graphics;
      
      private var inStrokePane:Shape;
      
      private var inStrokeGraphics:Graphics;
      
      private var lastTileType:TileType;
      
      private var hitPane:Shape;
      
      private var hitGraphics:Graphics;
      
      private var hitMatrix:Matrix;
      
      private var prevAnchor:Point;
      
      private var nextAnchor:Point;
      
      public var innerLineSize:Number = 7;
      
      public var outerLineSize:Number = 10;
      
      public var outerLineColor:int = 0;
      
      public function BorderPainter(rc:RenderContext)
      {
         super(rc);
         this.initPaintVars();
      }
      
      private function initPaintVars() : void
      {
         this.prevAnchor = new Point();
         this.nextAnchor = new Point();
      }
      
      public function startPaintBatch() : void
      {
         this.inStrokeGraphics.clear();
         this.outStrokeGraphics.clear();
         if(this._drawHits)
         {
            this.hitGraphics.clear();
         }
      }
      
      public function endPaintBatch() : void
      {
         this.renderContext.viewBitmap.draw(this.outStrokePane,this.renderContext.viewMatrix,null,null,this.renderContext.viewPaintRect);
         this.renderContext.viewBitmap.draw(this.inStrokePane,this.renderContext.viewMatrix,null,null,this.renderContext.viewPaintRect);
         if(this._drawHits)
         {
            this.renderContext.hitBitmap.draw(this.hitPane,this.hitMatrix,null,null,this.renderContext.hitPaintRect);
         }
      }
      
      public function startStroke(startX:Number, startY:Number) : void
      {
         this.lastTileType = null;
         if(this._drawHits)
         {
            this.hitGraphics.moveTo(startX,startY);
         }
         this.outStrokeGraphics.moveTo(startX,startY);
         this.inStrokeGraphics.moveTo(startX,startY);
      }
      
      public function curveStroke(ctrlPt:Point, nextX:Number, nextY:Number, tileBorders:uint, tileType:BuildingTileType) : void
      {
         if(this.lastTileType != tileType)
         {
            if(tileType.outerLineSize >= 0)
            {
               this.outStrokeGraphics.lineStyle(tileType.outerLineSize,tileType.outerLineColor,1);
            }
            else
            {
               this.outStrokeGraphics.lineStyle(this.outerLineSize,tileType.outerLineColor,1);
            }
            if(tileType.innerLineSize >= 0)
            {
               this.inStrokeGraphics.lineStyle(tileType.innerLineSize,tileType.innerLineColor,1);
            }
            else
            {
               this.inStrokeGraphics.lineStyle(this.innerLineSize,tileType.innerLineColor,1);
            }
            this.lastTileType = tileType;
         }
         if(tileType.drawBorder)
         {
            this.outStrokeGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
            this.inStrokeGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         }
         else
         {
            this.outStrokeGraphics.moveTo(nextX,nextY);
            this.inStrokeGraphics.moveTo(nextX,nextY);
         }
         if(this._drawHits)
         {
            this.hitGraphics.curveTo(ctrlPt.x,ctrlPt.y,nextX,nextY);
         }
      }
      
      public function lineStroke(nextX:Number, nextY:Number, tileBorders:uint, tileType:BuildingTileType) : void
      {
         if(tileType != this.lastTileType)
         {
            if(tileType.outerLineSize >= 0)
            {
               this.outStrokeGraphics.lineStyle(tileType.outerLineSize,tileType.outerLineColor,1,false,"normal","square");
            }
            else
            {
               this.outStrokeGraphics.lineStyle(this.outerLineSize,tileType.outerLineColor,1,false,"normal","square");
            }
            if(tileType.innerLineSize >= 0)
            {
               this.inStrokeGraphics.lineStyle(tileType.innerLineSize,tileType.innerLineColor,1,false,"normal","square");
            }
            else
            {
               this.inStrokeGraphics.lineStyle(this.innerLineSize,tileType.innerLineColor,1,false,"normal","square");
            }
            this.lastTileType = tileType;
         }
         if(tileType.drawBorder)
         {
            this.outStrokeGraphics.lineTo(nextX,nextY);
            this.inStrokeGraphics.lineTo(nextX,nextY);
         }
         else
         {
            this.outStrokeGraphics.moveTo(nextX,nextY);
            this.inStrokeGraphics.moveTo(nextX,nextY);
         }
         if(this._drawHits)
         {
            this.hitGraphics.lineTo(nextX,nextY);
         }
      }
      
      override public function setRenderContext(rc:RenderContext) : void
      {
         super.setRenderContext(rc);
         this.inStrokePane = rc.viewFillPane;
         this.inStrokeGraphics = rc.viewGraphics;
         this.outStrokePane = rc.viewStrokePane;
         this.outStrokeGraphics = rc.viewStrokeGraphics;
         this.hitPane = rc.hitPane;
         this.hitGraphics = rc.hitGraphics;
         this.hitMatrix = rc.hitMatrix;
      }
   }
}

