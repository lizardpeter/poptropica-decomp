package game.scenes.lands.shared.tileLib.painters
{
   import flash.display.Graphics;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class OutlineHitPainter extends BasePainter
   {
      
      private var hitGraphics:Graphics;
      
      public function OutlineHitPainter(rc:RenderContext)
      {
         super(rc);
         this._drawHits = true;
      }
      
      public function startPaintBatch() : void
      {
         this.hitGraphics = this.renderContext.hitGraphics;
         this.hitGraphics.clear();
      }
      
      public function endPaintBatch() : void
      {
         this.renderContext.hitBitmap.draw(this.renderContext.hitPane,this.renderContext.hitMatrix,null,null,this.renderContext.hitPaintRect);
      }
      
      public function startStroke(startX:Number, startY:Number) : void
      {
         this.hitGraphics.moveTo(startX,startY);
      }
      
      public function lineStroke(nextX:Number, nextY:Number, tileBorders:uint, tileType:TileType) : void
      {
         if(tileBorders & 4 && tileType.hitCeilingColor != 0)
         {
            this.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitCeilingColor);
            this.hitGraphics.lineTo(nextX,nextY);
         }
         else if(tileBorders & (8 | 2) && tileType.hitWallColor != 0)
         {
            this.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitWallColor);
            this.hitGraphics.lineTo(nextX,nextY);
         }
         else if(tileType.hitGroundColor != 0 && tileBorders == 1)
         {
            this.hitGraphics.lineStyle(tileType.hitLineSize,tileType.hitGroundColor);
            this.hitGraphics.lineTo(nextX,nextY);
         }
         else
         {
            this.hitGraphics.moveTo(nextX,nextY);
         }
      }
   }
}

