function checkFinished()
{
   if(!finished)
   {
      finished = true;
      col = 1;
      row = 1;
      i = 1;
      while(i <= columns * rows)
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
         i++;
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
i = 1;
while(i <= columns * rows)
{
   pieceName = "r" + row + "c" + col;
   piece = attachMovie("Piece",pieceName,i);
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
   i++;
}
