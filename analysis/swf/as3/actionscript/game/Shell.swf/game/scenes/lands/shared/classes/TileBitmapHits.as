package game.scenes.lands.shared.classes
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.util.CharUtils;
   
   public class TileBitmapHits
   {
      
      private var bitmap:BitmapData;
      
      private var bitmapScale:Number;
      
      private var mapOffsetX:int;
      
      private var _scaleOffset:Number;
      
      private var tileSize:int = 32;
      
      private var _tscale:Number;
      
      public function TileBitmapHits(hitBitmap:BitmapData, bm_scale:Number, mapOffset:int)
      {
         super();
         this.bitmap = hitBitmap;
         this.bitmapScale = bm_scale;
         this._tscale = this.tileSize * bm_scale;
         this.mapOffsetX = mapOffset;
         this._scaleOffset = mapOffset * bm_scale;
      }
      
      public function setTileSize(tsize:int) : void
      {
         this.tileSize = tsize;
         this._tscale = tsize * this.bitmapScale;
      }
      
      public function findTopEmpty(c:int) : int
      {
         var tscale:Number = this._tscale;
         var x:Number = -this._scaleOffset + tscale * (c + 0.5);
         var y:Number = 0.5 * tscale;
         while(this.bitmap.getPixel(x,y) != 0)
         {
            y += tscale;
            if(y > this.bitmap.height)
            {
               break;
            }
         }
         return int(y / tscale);
      }
      
      public function getMapPoint(r:int, c:int) : Point
      {
         return new Point(-this.mapOffsetX + c * this.tileSize,r * this.tileSize);
      }
      
      public function getTilePoint(tile:LandTile) : Point
      {
         return new Point(-this.mapOffsetX + tile.col * this.tileSize,tile.row * this.tileSize);
      }
      
      public function getTileCenter(tile:LandTile) : Point
      {
         return new Point(-this.mapOffsetX + (tile.col + 0.5) * this.tileSize,(tile.row + 0.5) * this.tileSize);
      }
      
      public function findTopFilled(c:int) : int
      {
         var tscale:Number = this._tscale;
         var x:Number = -this._scaleOffset + tscale * (c + 0.5);
         var y:Number = 0.5 * tscale;
         while(this.bitmap.getPixel(x,y) == 0)
         {
            y += tscale;
            if(y > this.bitmap.height)
            {
               break;
            }
         }
         return int(y / tscale);
      }
      
      public function findBlockedX(r:int, direction:int = 1) : Number
      {
         var x:Number = NaN;
         var tscale:Number = this._tscale;
         var y:Number = (r + 0.5) * tscale;
         if(direction > 0)
         {
            x = 0.5 * tscale;
            while(this.bitmap.getPixel(x,y) == 0)
            {
               x += tscale;
               if(x > this.bitmap.width)
               {
                  break;
               }
            }
         }
         else
         {
            x = this.bitmap.width - 0.5 * tscale;
            while(this.bitmap.getPixel(x,y) == 0)
            {
               x -= tscale;
               if(x < 0)
               {
                  break;
               }
            }
         }
         return x / this.bitmapScale;
      }
      
      public function getHitAt(x:Number, y:Number) : uint
      {
         return this.bitmap.getPixel(x * this.bitmapScale,y * this.bitmapScale);
      }
      
      public function findTopY(x:Number) : Number
      {
         x *= this.bitmapScale;
         var tscale:Number = this._tscale;
         var y:Number = 0.5 * tscale;
         while(this.bitmap.getPixel(x,y) == 0)
         {
            y += tscale;
            if(y > this.bitmap.height)
            {
               break;
            }
         }
         return y / this.bitmapScale;
      }
      
      public function isEmpty(x:int, y:int) : Boolean
      {
         return this.bitmap.getPixel(x * this.bitmapScale,y * this.bitmapScale) == 0;
      }
      
      public function isEmptyTile(r:int, c:int) : Boolean
      {
         var tscale:Number = this._tscale;
         return this.bitmap.getPixel(this._scaleOffset + tscale * (c + 0.5),tscale * (r + 0.5)) == 0;
      }
      
      public function directionSearch(e:Entity, spatial:Spatial, xDir:int, maxColDist:int = 8, maxSlope:int = 8) : void
      {
         var ycutoff:Number = NaN;
         var tscale:Number = this._tscale;
         var x:Number = tscale * (Math.floor((spatial.x - this.mapOffsetX) / this.tileSize) + 0.5);
         var y:Number = tscale * (Math.floor(spatial.y / this.tileSize) + 0.5);
         var lastX:Number = x += this._scaleOffset;
         var lastY:Number = y;
         y += tscale;
         var blocked:Boolean = false;
         for(xDir *= tscale; maxColDist-- > 0; )
         {
            x += xDir;
            if(x < 0)
            {
               x = tscale;
               break;
            }
            if(x >= this.bitmap.width)
            {
               x = this.bitmap.width - tscale;
               break;
            }
            if(this.bitmap.getPixel(x,y) != 0)
            {
               ycutoff = y - maxSlope * tscale;
               do
               {
                  y -= tscale;
                  if(y < ycutoff)
                  {
                     blocked = true;
                     break;
                  }
               }
               while(this.bitmap.getPixel(x,y) != 0);
            }
            else
            {
               ycutoff = y + maxSlope * tscale;
               do
               {
                  y += tscale;
                  if(y > ycutoff)
                  {
                     blocked = true;
                     break;
                  }
               }
               while(this.bitmap.getPixel(x,y) == 0);
            }
            if(blocked)
            {
               CharUtils.moveToTarget(e,lastX / this.bitmapScale,lastY / this.bitmapScale);
               break;
            }
            lastX = x;
            lastY = y;
         }
         CharUtils.moveToTarget(e,x / this.bitmapScale,y / this.bitmapScale);
      }
      
      public function lineTest(startX:Number, startY:Number, endPt:Point) : Boolean
      {
         var endTest:Number = NaN;
         var dx:Number = this.bitmapScale * (2 * (endPt.x - startX) / this.tileSize);
         var dy:Number = this.bitmapScale * (2 * (endPt.y - startY) / this.tileSize);
         var x:Number = this.bitmapScale * startX;
         var y:Number = this.bitmapScale * startY;
         if(this.bitmap.getPixel(x,y) != 0)
         {
            return true;
         }
         x += dx;
         y += dy;
         if(Math.abs(dx) > Math.abs(dy))
         {
            endTest = endPt.x * this.bitmapScale;
            if(dx > 0)
            {
               while(x < endTest)
               {
                  if(this.bitmap.getPixel(x,y) != 0)
                  {
                     endPt.setTo((x - dx) / this.bitmapScale,(y - dy) / this.bitmapScale);
                     return true;
                  }
                  x += dx;
                  y += dy;
               }
            }
            else
            {
               while(x > endTest)
               {
                  if(this.bitmap.getPixel(x,y) != 0)
                  {
                     endPt.setTo((x - dx) / this.bitmapScale,(y - dy) / this.bitmapScale);
                     return true;
                  }
                  x += dx;
                  y += dy;
               }
            }
         }
         else
         {
            endTest = endPt.y * this.bitmapScale;
            if(dy > 0)
            {
               while(y < endTest)
               {
                  if(this.bitmap.getPixel(x,y) != 0)
                  {
                     endPt.setTo((x - dx) / this.bitmapScale,(y - dy) / this.bitmapScale);
                     return true;
                  }
                  x += dx;
                  y += dy;
               }
            }
            else
            {
               while(y >= endTest)
               {
                  if(this.bitmap.getPixel(x,y) != 0)
                  {
                     endPt.setTo((x - dx) / this.bitmapScale,(y - dy) / this.bitmapScale);
                     return true;
                  }
                  x += dx;
                  y += dy;
               }
            }
         }
         return false;
      }
   }
}

