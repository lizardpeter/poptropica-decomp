package game.scenes.lands.shared.tileLib.renderers
{
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   
   public class DecalRenderer extends MapRenderer
   {
      
      private var drawHits:Boolean = false;
      
      private var clipMatrix:Matrix;
      
      private var clipRect:Rectangle;
      
      private var hitMatrix:Matrix;
      
      private var hitRect:Rectangle;
      
      private var mapOffsetX:int;
      
      private var mapOffsetY:int;
      
      private var hitColorTrans:ColorTransform;
      
      public function DecalRenderer(tmap:TileMap, rc:RenderContext)
      {
         super(tmap);
         this.clipMatrix = new Matrix();
         this.clipRect = new Rectangle(0,0,this.tileSize,this.tileSize);
         if(rc.drawHits)
         {
            this.drawHits = tmap.drawHits;
            if(this.drawHits)
            {
               this.hitColorTrans = new ColorTransform(0,0,0,1);
               this.hitMatrix = new Matrix(0.5,0,0,0.5);
               this.hitRect = new Rectangle(0,0,this.tileSize * 0.5,this.tileSize * 0.5);
            }
         }
         else
         {
            this.drawHits = false;
         }
         this.setRenderContext(rc);
      }
      
      override public function render() : void
      {
         this.renderRange(0,this.tileMap.rows - 1,0,this.tileMap.cols - 1);
      }
      
      override public function renderArea(eraseRect:Rectangle) : void
      {
         var minRow:int = Math.floor(eraseRect.y / this.tileSize);
         var maxRow:int = Math.floor(eraseRect.bottom / this.tileSize);
         var minCol:int = Math.floor(eraseRect.x / this.tileSize);
         var maxCol:int = Math.floor(eraseRect.right / this.tileSize);
         if(minRow < 0)
         {
            minRow = 0;
         }
         if(maxRow > this.tileMap.rows)
         {
            maxRow = this.tileMap.rows;
         }
         if(minCol < 0)
         {
            minCol = 0;
         }
         if(maxCol > this.tileMap.cols)
         {
            maxCol = this.tileMap.cols;
         }
         this.renderRange(minRow,maxRow,minCol,maxCol);
      }
      
      private function renderRange(minRow:int, maxRow:int, minCol:int, maxCol:int) : void
      {
         var tile:LandTile = null;
         var clipType:ClipTileType = null;
         var baseXOffset:int = 0;
         var r:int = 0;
         var c:int = 0;
         var baseYOffset:int = minRow * this.tileSize;
         for(r = minRow; r < maxRow; )
         {
            baseXOffset = this.mapOffsetX + (minCol - 1) * this.tileSize;
            for(c = minCol; c < maxCol; )
            {
               baseXOffset += this.tileSize;
               tile = this.tileMap.getTile(r,c);
               if(tile.type != 0)
               {
                  clipType = this.tileSet.getTypeByCode(tile.type) as ClipTileType;
                  if(clipType != null)
                  {
                     this.clipRect.x = this.clipMatrix.tx = baseXOffset;
                     this.clipRect.y = this.clipMatrix.ty = baseYOffset;
                     this.drawTileClip(tile,clipType);
                  }
               }
               c++;
            }
            baseYOffset += this.tileSize;
            r++;
         }
      }
      
      private function drawTileClip(tile:LandTile, clipType:ClipTileType) : void
      {
         if(tile.tileDataX < 0)
         {
            this.clipMatrix.a = -1;
         }
         else
         {
            this.clipMatrix.a = 1;
         }
         this.clipMatrix.tx -= tile.tileDataX * this.tileSize;
         this.clipMatrix.ty -= tile.tileDataY * this.tileSize;
         this.renderContext.viewBitmap.draw(clipType.clip,this.clipMatrix,null,null,this.clipRect);
         if(this.drawHits && clipType.drawHits && clipType.fillHits)
         {
            this.hitMatrix.a = this.clipMatrix.a / 2;
            this.hitMatrix.tx = this.clipMatrix.tx / 2;
            this.hitMatrix.ty = this.clipMatrix.ty / 2;
            this.hitRect.setTo(this.clipRect.x / 2,this.clipRect.y / 2,this.clipRect.width / 2,this.clipRect.height / 2);
            this.hitColorTrans.color = clipType.hitFillColor;
            this.renderContext.hitBitmap.draw(clipType.clip,this.hitMatrix,this.hitColorTrans,null,this.hitRect);
         }
      }
      
      override public function setRenderContext(rc:RenderContext) : void
      {
         this.renderContext = rc;
         this.mapOffsetX = rc.viewMatrix.tx;
         if(this.hitMatrix && rc.drawHits)
         {
            this.hitMatrix.copyFrom(rc.hitMatrix);
         }
      }
   }
}

