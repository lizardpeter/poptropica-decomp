function makeDrop()
{
   count++;
   drop = attachMovie("Drop", "drop" + count, count);
   drop._xscale = drop._yscale = Math.random() * 50 + 50;
   drop.vy = Math.random() * 2 - 1;
   drop.vx = Math.random() * 1 - 0.5;
   drop.onEnterFrame = moveDrop;
}
function moveDrop()
{
   this.vy += 1.5;
   this._x += this.vx;
   this._y += this.vy;
   this._yscale += this.vy / 2;
   if(this._y > ground)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
count = 0;
ground = 190;
onEnterFrame = function()
{
   makeDrop();
};
