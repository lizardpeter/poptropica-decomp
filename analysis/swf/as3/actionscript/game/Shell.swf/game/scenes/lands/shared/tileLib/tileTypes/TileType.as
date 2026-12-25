package game.scenes.lands.shared.tileLib.tileTypes
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.IBitmapDrawable;
   import flash.geom.Matrix;
   
   public class TileType
   {
      
      public static var ICON_FILL_COLOR:uint = 8440830;
      
      public static var ICON_LINE_COLOR:uint = 1189460;
      
      public var type:uint;
      
      public var name:String;
      
      public var level:int = 0;
      
      public var allowMining:Boolean = true;
      
      public var allowEdit:Boolean = true;
      
      public var unbreakable:Boolean = false;
      
      public var drawBorder:Boolean = true;
      
      public var viewLineColor:uint = 0;
      
      public var viewLineAlpha:Number = 1;
      
      public var viewLineSize:Number = NaN;
      
      public var viewBitmapFill:BitmapData;
      
      public var viewSourceFile:String;
      
      public var hitCeilingColor:uint = 16763904;
      
      public var hitGroundColor:uint = 65280;
      
      public var hitWallColor:uint = 16737792;
      
      public var hitLineSize:int = 10;
      
      public var drawHits:Boolean = true;
      
      public var fillHits:Boolean = true;
      
      public var drawOrder:int = 1;
      
      private var _colorBitmap:BitmapData;
      
      public function TileType()
      {
         super();
      }
      
      public function get colorBitmap() : BitmapData
      {
         if(!this._colorBitmap)
         {
            if(this.viewBitmapFill)
            {
               this._colorBitmap = this.viewBitmapFill;
            }
            else
            {
               this.createColorMap();
            }
         }
         return this._colorBitmap;
      }
      
      private function createColorMap() : void
      {
         this._colorBitmap = new BitmapData(3,3,false,0);
         var d:DisplayObject = this.image as DisplayObject;
         this._colorBitmap.draw(d,new Matrix(3 / d.width,0,0,3 / d.height));
      }
      
      public function get image() : IBitmapDrawable
      {
         return this.viewBitmapFill;
      }
      
      public function destroy() : void
      {
         this.viewBitmapFill.dispose();
      }
   }
}

