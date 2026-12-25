package game.scenes.lands.shared.tileLib.generation.generators
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   
   public class FlatGenerator extends MapGenerator
   {
      
      public var height:int = 5;
      
      public var tileType:int = 4;
      
      public var mixedTiles:Boolean = true;
      
      public function FlatGenerator(tmap:TileMap)
      {
         super(tmap);
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = super.tileMap.getTiles();
         var minRow:int = super.tileMap.rows - height;
         if(minRow < 0)
         {
            minRow = 0;
         }
         if(this.tileMap.allowMixedTiles)
         {
            for(r = tiles.length - 1; r >= minRow; )
            {
               for(c = super.tileMap.cols - 1; c >= 0; )
               {
                  tiles[r][c].type |= this.tileType;
                  c--;
               }
               r--;
            }
         }
         else
         {
            for(r = tiles.length - 1; r >= minRow; )
            {
               for(c = super.tileMap.cols - 1; c >= 0; )
               {
                  tiles[r][c].type = this.tileType;
                  c--;
               }
               r--;
            }
         }
      }
   }
}

