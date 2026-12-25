package game.scenes.lands.shared.tileLib.tileTypes
{
   import flash.display.BitmapData;
   import flash.display.IBitmapDrawable;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   
   public class ClipTileType extends TileType
   {
      
      public static var TestBitmap:BitmapData;
      
      public var loading:Boolean = false;
      
      public var clip:MovieClip;
      
      public var cost:int = 0;
      
      public var hitFillColor:uint;
      
      public function ClipTileType()
      {
         super();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.clip = null;
      }
      
      override public function get image() : IBitmapDrawable
      {
         return this.clip;
      }
      
      public function clearDecal(tileMap:TileMap, clearRect:Rectangle) : void
      {
         var decalTileSize:int = tileMap.tileSize;
         var dropCol:int = Math.floor(clearRect.x / decalTileSize);
         var dropRow:int = Math.floor(clearRect.y / decalTileSize);
         tileMap.clearTypeRange(dropRow,dropCol,dropRow + clearRect.height / decalTileSize,dropCol + clearRect.width / decalTileSize,this.type);
      }
      
      public function dropDecal(tileMap:TileMap, decalRect:Rectangle) : void
      {
         var tile:LandTile = null;
         var r:int = 0;
         var c:int = 0;
         var visRect:Rectangle = null;
         var decalTileSize:int = tileMap.tileSize;
         var dropCol:int = Math.floor(decalRect.x / decalTileSize);
         if(dropCol < 0)
         {
            dropCol = 0;
         }
         var dropRow:int = Math.floor(decalRect.y / decalTileSize);
         if(dropRow < 0)
         {
            dropRow = 0;
         }
         var decalCols:int = decalRect.width / decalTileSize;
         if(dropCol + decalCols > tileMap.cols)
         {
            decalCols = tileMap.cols - dropCol;
         }
         var decalRows:int = decalRect.height / decalTileSize;
         if(dropRow + decalRows > tileMap.rows)
         {
            decalRows = tileMap.rows - dropRow;
         }
         var decalClip:MovieClip = this.clip;
         var bm:BitmapData = TestBitmap;
         var mat:Matrix = new Matrix();
         mat.a = mat.d = bm.width / decalTileSize;
         decalTileSize = bm.width;
         mat.ty = 0;
         for(r = 0; r < decalRows; )
         {
            mat.tx = 0;
            for(c = 0; c < decalCols; )
            {
               bm.fillRect(bm.rect,0);
               bm.draw(decalClip,mat);
               mat.tx -= decalTileSize;
               visRect = bm.getColorBoundsRect(4278190080,0,false);
               if(!(visRect.width == 0 || visRect.height == 0))
               {
                  tile = tileMap.getTile(dropRow + r,dropCol + c);
                  tile.type = this.type;
                  tile.tileDataX = c;
                  tile.tileDataY = r;
               }
               c++;
            }
            mat.ty -= decalTileSize;
            r++;
         }
      }
      
      public function swapClipTile(tileLayer:TileLayer, swapTile:TileSelector, swapId:uint, offsetX:int = 0, offsetY:int = 0) : void
      {
         var tileMap:TileMap = swapTile.tileMap;
         var newType:ClipTileType = tileMap.tileSet.getTypeByCode(swapId) as ClipTileType;
         var tile:LandTile = swapTile.tile;
         var baseCol:int = tile.col - tile.tileDataX;
         var baseRow:int = tile.row - tile.tileDataY;
         var decalRect:Rectangle = new Rectangle(baseCol * tileMap.tileSize,baseRow * tileMap.tileSize,this.clip.root.loaderInfo.width,this.clip.root.loaderInfo.height);
         if(tile.tileDataX >= 0)
         {
            this.clearDecal(tileMap,decalRect);
            if(newType != null)
            {
               decalRect.width = newType.clip.root.loaderInfo.width;
               decalRect.height = newType.clip.root.loaderInfo.height;
               decalRect.x += offsetX * tileMap.tileSize;
               decalRect.y += offsetY * tileMap.tileSize;
               newType.dropDecal(tileMap,decalRect);
            }
         }
         else
         {
            decalRect.x -= decalRect.width;
            this.clearDecal(tileMap,decalRect);
            if(newType != null)
            {
               decalRect.width = newType.clip.root.loaderInfo.width;
               decalRect.height = newType.clip.root.loaderInfo.height;
               decalRect.x += this.clip.root.loaderInfo.width - decalRect.width - offsetX * tileMap.tileSize;
               decalRect.y += offsetY * tileMap.tileSize;
               newType.dropFlippedDecal(tileMap,decalRect);
            }
         }
         tileLayer.renderArea(decalRect);
      }
      
      public function dropFlippedDecal(tileMap:TileMap, decalRect:Rectangle) : void
      {
         var tile:LandTile = null;
         var r:int = 0;
         var visRect:Rectangle = null;
         var decalTileSize:int = tileMap.tileSize;
         var dropCol:int = Math.floor(decalRect.x / decalTileSize);
         if(dropCol < 0)
         {
            dropCol = 0;
         }
         var dropRow:int = Math.floor(decalRect.y / decalTileSize);
         if(dropRow < 0)
         {
            dropRow = 0;
         }
         var decalCols:int = decalRect.width / decalTileSize;
         var c:int = decalCols - 1;
         if(dropCol + c >= tileMap.cols)
         {
            c = tileMap.cols - dropCol - 1;
         }
         var decalRows:int = decalRect.height / decalTileSize;
         if(dropRow + decalRows > tileMap.rows)
         {
            decalRows = tileMap.rows - dropRow;
         }
         var decalClip:MovieClip = this.clip;
         var bm:BitmapData = TestBitmap;
         var mat:Matrix = new Matrix();
         mat.a = mat.d = bm.width / decalTileSize;
         decalTileSize = bm.width;
         while(c >= 0)
         {
            mat.tx = -(decalCols - 1 - c) * decalTileSize;
            for(r = 0; r < decalRows; )
            {
               mat.ty = -r * decalTileSize;
               bm.fillRect(bm.rect,0);
               bm.draw(decalClip,mat);
               visRect = bm.getColorBoundsRect(4278190080,0,false);
               if(!(visRect.width == 0 || visRect.height == 0))
               {
                  tile = tileMap.getTile(dropRow + r,dropCol + c);
                  tile.type = this.type;
                  tile.tileDataX = -(decalCols - c);
                  tile.tileDataY = r;
               }
               r++;
            }
            c--;
         }
      }
   }
}

