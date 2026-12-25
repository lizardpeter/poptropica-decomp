package game.scenes.lands.shared.tileLib.generation.generators
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.generation.data.TileBranch;
   
   public class BranchGenerator extends MapGenerator
   {
      
      public var veinType:uint = 4;
      
      public var maxRoots:int = 6;
      
      public var maxBranchLen:int = 16;
      
      public var minBranchLen:int = 4;
      
      public var maxBranches:int = 8;
      
      public var forwardChance:Number = 0.8;
      
      public var softTurnChance:Number = 0.8;
      
      public var branchSpawnChance:Number = 0.3;
      
      public function BranchGenerator(tmap:TileMap)
      {
         super(tmap);
      }
      
      override public function generate(gameData:LandGameData = null) : void
      {
         var tile:* = null;
         var branch:TileBranch = null;
         var dir:int = 0;
         var curLen:int = 0;
         this.randomMap = gameData.worldRandoms.randMap;
         var branches:Vector.<TileBranch> = new Vector.<TileBranch>();
         var count:int = Math.random() * this.maxRoots;
         while(branches.length < count)
         {
            branches.push(new TileBranch(this.getRandDir(),this.randomMap.getRandom() * this.tileMap.rows,this.randomMap.getRandom() * this.tileMap.cols,this.minBranchLen + this.randomMap.getRandom() * (this.maxBranchLen - this.minBranchLen)));
         }
         var maxRow:int = this.tileMap.rows - 1;
         var maxCol:int = this.tileMap.cols - 1;
         while(branches.length > 0)
         {
            branch = branches.pop();
            curLen = 0;
            while(curLen < branch.maxLen)
            {
               this.tileMap.getTile(branch.row,branch.col).type = this.veinType;
               if(curLen > this.minBranchLen)
               {
                  dir = branch.direction;
                  if(this.randomMap.getRandom() < this.branchSpawnChance)
                  {
                     branches.push(new TileBranch(this.getSubDir(dir),branch.row,branch.col,0.75 * (branch.maxLen - curLen)));
                  }
               }
               if(dir < 4 && dir > 0)
               {
                  if(++branch.col > maxCol)
                  {
                     break;
                  }
               }
               else if(dir > 4)
               {
                  if(--branch.col < 0)
                  {
                     break;
                  }
               }
               if(dir == 7 || dir == 0 || dir == 1)
               {
                  if(--branch.row < 0)
                  {
                     break;
                  }
               }
               else if(dir == 5 || dir == 3 || dir == 4)
               {
                  if(++branch.row > maxRow)
                  {
                     break;
                  }
               }
            }
         }
      }
      
      private function getSubDir(dir:int) : int
      {
         var n:Number = this.randomMap.getRandom();
         if(n > this.softTurnChance)
         {
            if(this.randomMap.getRandom() < 0.5)
            {
               return dir - 1 & 7;
            }
            return dir + 1 & 7;
         }
         if(this.randomMap.getRandom() < 0.5)
         {
            return dir - 2 & 7;
         }
         return dir + 2 & 7;
      }
      
      private function tryTurn(dir:int) : int
      {
         var n:Number = this.randomMap.getRandom();
         if(n > this.forwardChance)
         {
            n = this.randomMap.getRandom();
            if(n > this.softTurnChance)
            {
               if(this.randomMap.getRandom() < 0.5)
               {
                  return dir - 1 & 7;
               }
               return dir + 1 & 7;
            }
            if(this.randomMap.getRandom() < 0.5)
            {
               return dir - 2 & 7;
            }
            return dir + 2 & 7;
         }
         return dir;
      }
      
      protected function getRandDir() : int
      {
         return 8 * Math.random();
      }
   }
}

