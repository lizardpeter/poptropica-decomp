class HareAI
{
   static var FOX = 1;
   static var HARE = 2;
   function HareAI(b)
   {
      this.board = b;
      this.minMax = new MiniMax(this, this.getUtil);
   }
   function isTerminal()
   {
      if(this.board.checkWin() == 0)
      {
         return false;
      }
      else
      {
         return true;
      }
   }
   function findBest()
   {
      return this.minMax.findMin(1 + Math.floor(3 * Math.random()));
   }
   function getMoves()
   {
      if(this.board.curTurn == HareAI.FOX)
      {
         return this.board.getFoxMoves();
      }
      else
      {
         return this.board.getHareMoves();
      }
   }
   function doMove(m)
   {
      m[2].loc = m[1];
      this.board.doMove(m[0], m[1]);
   }
   function undoMove(m)
   {
      m[2].loc = m[0];
      this.board.undoMove(m[0], m[1]);
   }
   function getUtil()
   {
      return this.board.getUtil();
   }
}
