package game.scenes.lands.shared.classes
{
   public class TileTypeSpecial
   {
      
      public var specialType:String;
      
      public var swapTile:uint = 0;
      
      public var offsetX:int = 0;
      
      public var offsetY:int = 0;
      
      public var clickable:Boolean;
      
      public var bonus:int = 0;
      
      public var refund:Boolean = false;
      
      public var sound:String = "";
      
      public function TileTypeSpecial()
      {
         super();
      }
   }
}

