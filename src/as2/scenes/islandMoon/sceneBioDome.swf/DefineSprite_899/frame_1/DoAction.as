function makeBubbles()
{
   wait++;
   b = attachMovie("Bubble", "bubble" + wait, wait);
   b.vx = Math.random() * 4 - 2;
   b.vy = Math.random() * 4 + 8;
   b._xscale = b._yscale = Math.random() * 50 + 50;
   b.onEnterFrame = moveBubble;
   if(wait > 60)
   {
      delete this.onEnterFrame;
      bubbleButton._visible = false;
   }
}
function moveBubble()
{
   this.vy += -0.5;
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   if(Math.abs(this._x) > 25 || this._y < 5 && this.vy < 0)
   {
      this.removeMovieClip();
   }
}
hit.onRollOver = _root.useArrow;
hit.onRelease = function()
{
   wait = 0;
   bubbleButton._visible = true;
   onEnterFrame = makeBubbles;
};
bubbleButton._visible = false;
