function addSheet(xPos)
{
   sheetCount++;
   sheet = master.duplicateMovieClip("sheet" + sheetCount, sheetCount);
   sheet._x = xPos;
   sheet.onEnterFrame = function()
   {
      this._x += _parent.conveyer.speed;
      if(this._x < limit)
      {
         this.removeMovieClip();
      }
   };
}
limit = -20;
sheetCount = 0;
