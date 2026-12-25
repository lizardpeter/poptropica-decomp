package game.scenes.lands.shared.tileLib
{
   public class LandTile
   {
      
      public static const EMPTY:int = 0;
      
      public static const FILLED:int = 1;
      
      public static const TOP:uint = 1;
      
      public static const RIGHT:uint = 2;
      
      public static const BOTTOM:uint = 4;
      
      public static const LEFT:uint = 8;
      
      public static const VISUAL_BORDER:uint = 16;
      
      public static const BORDERS_ALL:uint = 15;
      
      public var type:uint;
      
      public var drawnBorders:uint = 0;
      
      public var search_id:uint = 0;
      
      public var row:int;
      
      public var col:int;
      
      public var tileDataX:Number;
      
      public var tileDataY:Number;
      
      public function LandTile(row:int = 0, col:int = 0)
      {
         super();
         this.row = row;
         this.col = col;
         this.type = 0;
      }
      
      public function jiggle(amt:Number) : void
      {
         this.tileDataX = -amt + Math.round(2 * amt * Math.random());
         this.tileDataY = -amt + Math.round(2 * amt * Math.random());
      }
   }
}

