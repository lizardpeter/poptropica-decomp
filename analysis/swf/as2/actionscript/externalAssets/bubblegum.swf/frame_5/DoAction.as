function explode()
{
   numPieces = 6;
   bubble._visible = false;
   i = 1;
   while(i <= numPieces)
   {
      p = attachMovie("colorPiece","p" + i,i);
      utils.ColorUtils.setClipColor(p,utils.ColorUtils.convertHexToRGB(gColor));
      p._xscale = p._yscale = Math.random() * 50 + 75;
      p._x = Math.random() * 20 - 10;
      p._y = Math.random() * 20 - 10;
      p.vx = p._x;
      p.vy = p._y;
      p.onEnterFrame = movePiece;
      i++;
   }
}
function movePiece()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 10;
   if(this._xscale <= 0)
   {
      numPieces--;
      if(numPieces < 1)
      {
         this._parent.removeMovieClip();
      }
      this.removeMovieClip();
   }
}
stop();
var gColor;
