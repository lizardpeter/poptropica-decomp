function movePiece()
{
   this.t += 0.1;
   this._xscale = this._yscale = this.baseScale + 7 * Math.sin(this.t);
}
stop();
i = 1;
while(i <= 4)
{
   p = this["p" + i];
   p._x = Math.random() * 40;
   p._y = Math.random() * 40;
   p._rotation = Math.random() * 360;
   p._xscale = p._yscale = p.baseScale = Math.random() * 50 + 50;
   p.t = p._x / 15;
   p.onEnterFrame = movePiece;
   i++;
}
