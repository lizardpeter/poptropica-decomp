function makeBubbles()
{
   if(Math.random() < 0.3)
   {
      depth++;
      b = attachMovie("Bubble", "bubble" + depth, depth);
      b.bx = b._x = Math.random() * this._width - this._width / 2;
      b._xscale = b._yscale = 0;
      b.vy = 0;
      b.t = 0;
      b.onEnterFrame = moveBubble;
   }
}
function moveBubble()
{
   this._xscale = this._yscale += (100 - this._xscale) / 8;
   this.t += 0.15;
   this._x = this.bx + 4 * Math.sin(this.t);
   this.vy -= 0.2;
   this.vy *= 0.95;
   this._y += this.vy;
   this._alpha -= 0.8;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
depth = 0;
onEnterFrame = makeBubbles;
