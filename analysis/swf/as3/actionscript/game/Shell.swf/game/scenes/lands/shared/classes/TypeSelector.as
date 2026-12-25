package game.scenes.lands.shared.classes
{
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TypeSelector
   {
      
      public var tileType:TileType;
      
      public var tileSet:TileSet;
      
      public function TypeSelector(type:TileType = null, tset:TileSet = null)
      {
         super();
         this.tileType = type;
         this.tileSet = tset;
      }
   }
}

