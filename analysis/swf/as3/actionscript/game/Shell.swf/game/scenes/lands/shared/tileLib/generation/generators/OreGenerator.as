package game.scenes.lands.shared.tileLib.generation.generators
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   
   public class OreGenerator extends MapGenerator
   {
      
      private const generateRow:int = 17;
      
      public var oreType:uint = 4;
      
      public var oreThreshold:uint = 13631488;
      
      public function OreGenerator(tmap:TileMap)
      {
         super(tmap);
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         var r:int = 0;
         var c:int = 0;
         var oreMap:RandomMap = gameData.worldRandoms.terrainMap;
         for(r = this.tileMap.rows - 1; r >= 0; )
         {
            for(c = this.tileMap.cols - 1; c >= 0; )
            {
               if(oreMap.getIntAt(c,r) > this.oreThreshold && this.tileMap.getTileType(r,c) != 0)
               {
                  this.tileMap.fillTypeAt(r,c,this.oreType);
               }
               c--;
            }
            r--;
         }
      }
   }
}

