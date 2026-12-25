package game.scenes.lands.shared.tileLib.tileTypes
{
   import flash.display.IBitmapDrawable;
   import flash.utils.Dictionary;
   
   public class TerrainTileType extends TileType
   {
      
      public const WallSlope:Number = Math.tan(1.117010721276371);
      
      public var details:Dictionary;
      
      public var hiliteSize:int = 24;
      
      public var hiliteAngle:int = 90;
      
      public var hiliteAlpha:Number = 0.09;
      
      public var useHilite:Boolean = false;
      
      public function TerrainTileType()
      {
         super();
      }
      
      override public function get image() : IBitmapDrawable
      {
         return this.viewBitmapFill;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.details = null;
      }
   }
}

