function checkFinished()
{
   if(!finished)
   {
      finished = true;
      col = 1;
      row = 1;
      for(i = 1; i <= columns * rows; i++)
      {
         piece = this["r" + row + "c" + col];
         col++;
         if(col > columns)
         {
            col = 1;
            row++;
         }
         if(piece.leftPiece && !piece.left)
         {
            finished = false;
         }
         if(piece.rightPiece && !piece.right)
         {
            finished = false;
         }
         if(piece.upPiece && !piece.up)
         {
            finished = false;
         }
         if(piece.downPiece && !piece.down)
         {
            finished = false;
         }
      }
      if(finished)
      {
         _parent.nextFrame();
      }
   }
}
col = 1;
row = 1;
columns = 3;
rows = 6;
curFrame = 1;
curDepth = 1000;
for(i = 1; i <= columns * rows; i++)
{
   pieceName = "r" + row + "c" + col;
   piece = attachMovie("Piece", pieceName, i);
   piece.gotoAndStop(curFrame);
   piece._x = Math.random() * 220 + 370;
   piece._y = Math.random() * 286 + 98;
   piece.col = col;
   piece.row = row;
   col++;
   if(col > columns)
   {
      col = 1;
      row++;
   }
   curFrame++;
}
