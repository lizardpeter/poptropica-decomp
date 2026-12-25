package game.scenes.lands.shared.tileLib.painters
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   
   public class RenderContext
   {
      
      public var viewMatrix:Matrix;
      
      public var viewBitmap:BitmapData;
      
      public var hitBitmap:BitmapData;
      
      public var hitMatrix:Matrix;
      
      public var viewPaintRect:Rectangle;
      
      public var hitPaintRect:Rectangle;
      
      public var viewFillPane:Shape;
      
      public var viewGraphics:Graphics;
      
      public var viewStrokePane:Shape;
      
      public var viewStrokeGraphics:Graphics;
      
      public var hitPane:Shape;
      
      public var hitGraphics:Graphics;
      
      public var mapOffsetX:int;
      
      public var mapOffsetY:int;
      
      public var curTile:LandTile;
      
      public var drawHits:Boolean;
      
      public var emptyFilters:Array = [];
      
      public function RenderContext(viewBitmap:BitmapData, hitBitmap:BitmapData = null, drawHits:Boolean = true)
      {
         super();
         this.viewBitmap = viewBitmap;
         this.hitBitmap = hitBitmap;
         if(hitBitmap != null)
         {
            this.drawHits = drawHits;
         }
         else
         {
            this.drawHits = false;
         }
      }
      
      public function clearContext() : void
      {
         this.viewBitmap.fillRect(this.viewBitmap.rect,0);
         this.viewPaintRect.setTo(0,0,this.viewBitmap.width,this.viewBitmap.height);
         if(this.hitBitmap)
         {
            this.hitBitmap.fillRect(this.hitBitmap.rect,0);
            this.hitPaintRect.setTo(0,0,this.hitBitmap.width,this.hitBitmap.height);
         }
      }
      
      public function clearMapRect(tileRect:Rectangle) : void
      {
         this.viewPaintRect.setTo(tileRect.x + this.mapOffsetX,tileRect.y,tileRect.width,tileRect.height);
         this.viewBitmap.fillRect(this.viewPaintRect,0);
         if(this.hitBitmap)
         {
            this.hitPaintRect.setTo(this.viewPaintRect.x >> 1,this.viewPaintRect.y >> 1,this.viewPaintRect.width >> 1,this.viewPaintRect.height >> 1);
            this.hitBitmap.fillRect(this.hitPaintRect,0);
         }
      }
      
      public function init(mapX:Number = 0, mapY:Number = 0, bitmapScale:Number = 0.5) : void
      {
         this.mapOffsetX = mapX;
         this.mapOffsetY = mapY;
         this.viewFillPane = new Shape();
         this.viewGraphics = this.viewFillPane.graphics;
         this.viewStrokePane = new Shape();
         this.viewStrokeGraphics = this.viewStrokePane.graphics;
         this.viewPaintRect = new Rectangle();
         this.viewMatrix = new Matrix(1,0,0,1,mapX,mapY);
         if(this.hitBitmap != null && this.drawHits)
         {
            this.initHitContext(bitmapScale);
         }
      }
      
      private function initHitContext(bitmapScale:Number = 0.5) : void
      {
         this.hitPane = new Shape();
         this.hitGraphics = this.hitPane.graphics;
         this.hitPaintRect = new Rectangle();
         this.hitMatrix = new Matrix(bitmapScale,0,0,bitmapScale,bitmapScale * this.mapOffsetX,bitmapScale * this.mapOffsetY);
      }
      
      public function clone(rc:RenderContext, bitmapScale:Number = 0.5) : void
      {
         this.mapOffsetX = rc.mapOffsetX;
         this.mapOffsetY = rc.mapOffsetY;
         this.viewFillPane = new Shape();
         this.viewGraphics = this.viewFillPane.graphics;
         this.viewStrokePane = new Shape();
         this.viewStrokeGraphics = this.viewStrokePane.graphics;
         this.viewPaintRect = new Rectangle();
         this.viewMatrix = rc.viewMatrix;
         if(this.hitBitmap != null && this.drawHits)
         {
            if(rc.hitBitmap != null && rc.drawHits)
            {
               this.hitPane = rc.hitPane;
               this.hitGraphics = rc.hitGraphics;
               this.hitPaintRect = rc.hitPaintRect;
               this.hitMatrix = rc.hitMatrix;
            }
            else
            {
               this.initHitContext(bitmapScale);
            }
         }
      }
   }
}

