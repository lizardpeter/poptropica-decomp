package game.scenes.lands.shared.classes
{
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TileSelector
   {
      
      public var tileMap:TileMap;
      
      public var tile:LandTile;
      
      public var tileType:TileType;
      
      public function TileSelector(tile:LandTile = null, type:TileType = null, tmap:TileMap = null)
      {
         super();
         this.tile = tile;
         this.tileType = type;
         this.tileMap = tmap;
      }
   }
}

