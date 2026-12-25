package game.scenes.lands.shared.tileLib.generation.generators
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   
   public class TunnelGenerator extends MapGenerator
   {
      
      private var fringe:Vector.<LandTile>;
      
      public var digSideChance:Number = 0.75;
      
      public var digUpChance:Number = 0.35;
      
      public var digDownChance:Number = 0.45;
      
      public var maxTunnels:int = 8;
      
      public function TunnelGenerator(tmap:TileMap = null)
      {
         super(tmap);
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         var tile:LandTile = null;
         var r:int = 0;
         var c:int = 0;
         var nxt:LandTile = null;
         this.randomMap = gameData.worldRandoms.randMap;
         this.tileMap.beginSearch();
         this.fringe = new Vector.<LandTile>();
         var count:int = this.randomMap.getRandom() * this.maxTunnels;
         while(this.fringe.length < count)
         {
            tile = this.getRandomTile();
            if(tile.type != 0)
            {
               this.fringe.push(tile);
            }
         }
         var curSearch:uint = this.tileMap.cur_search;
         var maxRow:int = this.tileMap.rows - 1;
         var maxCol:int = this.tileMap.cols - 1;
         while(fringe.length > 0)
         {
            tile = fringe.pop();
            tile.type = 0;
            r = tile.row;
            c = tile.col;
            if(r > 0)
            {
               nxt = this.tileMap.getTile(r - 1,c);
               if(nxt.search_id < curSearch && nxt.type != 0 && this.randomMap.getRandom() < this.digUpChance)
               {
                  nxt.search_id = curSearch;
                  fringe.push(nxt);
               }
            }
            else if(r < maxRow)
            {
               nxt = this.tileMap.getTile(r + 1,c);
               if(nxt.search_id < curSearch && nxt.type != 0 && this.randomMap.getRandom() < this.digDownChance)
               {
                  nxt.search_id = curSearch;
                  fringe.push(nxt);
               }
            }
            if(c > 0)
            {
               nxt = this.tileMap.getTile(r,c - 1);
               if(nxt.search_id < curSearch && nxt.type != 0 && this.randomMap.getRandom() < this.digSideChance)
               {
                  nxt.search_id = curSearch;
                  fringe.push(nxt);
               }
            }
            else if(c < maxCol)
            {
               nxt = this.tileMap.getTile(r,c + 1);
               if(nxt.search_id < curSearch && nxt.type != 0 && this.randomMap.getRandom() < this.digSideChance)
               {
                  nxt.search_id = curSearch;
                  fringe.push(nxt);
               }
            }
         }
      }
   }
}

