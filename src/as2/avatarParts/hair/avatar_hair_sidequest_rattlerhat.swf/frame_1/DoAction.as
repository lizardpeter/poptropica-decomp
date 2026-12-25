function initBounce(clip, damp, leftSide) /*: 4 1 3 2 */
{
   clip.vr = 0;
   clip.r = 0;
   if(leftSide)
   {
      clip.dir = 1;
   }
   else
   {
      clip.dir = -1;
   }
   clip.damp = damp;
   clip.onEnterFrame = bouncePart;
}
function bouncePart()
{
   this.r += this.dir * vy;
   this.ar = -this.r / 10;
   this.vr += this.ar;
   this.vr *= this.damp;
   this.r += this.vr;
   if(this.r > rLimit)
   {
      this.r = rLimit;
   }
   else if(this.r < -rLimit)
   {
      this.r = -rLimit;
   }
   this._rotation = this.r;
}
questOnly = true;
rLimit = 30;
initBounce(snakeHead, 0.7, true);
initBounce(snakeTail, 0.7);
