package game.scenes.lands.shared.tileLib.generation.data
{
   public class TileBranch
   {
      
      public var direction:int;
      
      public var row:int;
      
      public var col:int;
      
      public var maxLen:int;
      
      public var minLen:int;
      
      public var nextBranch:int;
      
      public var depth:int;
      
      public function TileBranch(branchDir:int, r:int, c:int, depth:int = 0, len_min:int = 1, len_max:int = 10)
      {
         super();
         this.maxLen = len_max;
         this.minLen = len_min;
         this.depth = depth;
         this.direction = branchDir;
         this.row = r;
         this.col = c;
      }
   }
}

