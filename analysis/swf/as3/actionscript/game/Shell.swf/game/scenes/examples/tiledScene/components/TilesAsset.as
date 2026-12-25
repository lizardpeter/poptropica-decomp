package game.scenes.examples.tiledScene.components
{
   import ash.core.Component;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class TilesAsset extends Component
   {
      
      public var displayObjects:Vector.<Bitmap>;
      
      public var tileAssetGrid:Vector.<Vector.<Vector.<Bitmap>>>;
      
      public function TilesAsset($movieClip:MovieClip, $cellWidth:Number, $cellHeight:Number, $totalWidth:Number, $totalHeight:Number)
      {
         var c:int = 0;
         var bitmapData:BitmapData = null;
         var matrix:Matrix = null;
         var d:int = 0;
         super();
         tileAssetGrid = new Vector.<Vector.<Vector.<Bitmap>>>();
         displayObjects = new Vector.<Bitmap>();
         for(c = 0; c < $movieClip.numChildren; )
         {
            bitmapData = new BitmapData($totalWidth,$totalHeight,true,0);
            matrix = new Matrix();
            matrix.tx = $movieClip.getChildAt(c).x;
            matrix.ty = $movieClip.getChildAt(c).y;
            bitmapData.draw($movieClip.getChildAt(c),matrix);
            displayObjects.push(new Bitmap(bitmapData));
            c++;
         }
         for(d = 0; d < displayObjects.length; )
         {
            tileAssetGrid.push(split9Grid(displayObjects[d],$cellWidth,$cellHeight));
            d++;
         }
      }
      
      private function split9Grid($bitmap:Bitmap, $cellWidth:Number, $cellHeight:Number) : Vector.<Vector.<Bitmap>>
      {
         var c:int = 0;
         var d:int = 0;
         var bitmapData:BitmapData = null;
         var rect:Rectangle = null;
         var bitmaps:Vector.<Vector.<Bitmap>> = new Vector.<Vector.<Bitmap>>();
         for(c = 0; c < 3; )
         {
            bitmaps[c] = new Vector.<Bitmap>();
            for(d = 0; d < 3; )
            {
               bitmapData = new BitmapData($cellWidth,$cellHeight,true,16777215);
               rect = new Rectangle(d * $cellWidth,c * $cellHeight,$cellWidth,$cellHeight);
               bitmapData.copyPixels($bitmap.bitmapData,rect,new Point(0,0));
               bitmaps[c][d] = new Bitmap(bitmapData);
               d++;
            }
            c++;
         }
         return bitmaps;
      }
   }
}

