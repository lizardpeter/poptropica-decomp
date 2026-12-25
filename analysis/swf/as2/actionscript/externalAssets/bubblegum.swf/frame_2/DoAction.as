function explode()
{
   numPieces = 8;
   bubble._visible = false;
   i = 1;
   while(i <= numPieces)
   {
      p = attachMovie("Smoke","p" + i,i);
      p._xscale = p._yscale = Math.random() * 70 + 70;
      p._rotation = Math.random() * 360;
      p._x = Math.random() * 20 - 10;
      p._y = Math.random() * 20 - 10;
      p.vx = p._x / 2;
      p.vy = p._y / 2;
      p.onEnterFrame = movePiece;
      i++;
   }
   glow._visible = false;
   delete glow.onEnterFrame;
}
function movePiece()
{
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 4;
   if(this._xscale < 5)
   {
      numPieces--;
      if(numPieces < 1)
      {
         this._parent.removeMovieClip();
      }
      this.removeMovieClip();
   }
}
glow.t = 0;
glow._xscale = glow._yscale = 50;
glow.onEnterFrame = function()
{
   this.t += 0.32;
   this._alpha = 50 - 50 * Math.cos(this.t);
   this._xscale = this._yscale += 2;
};
