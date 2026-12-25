function turnOn()
{
   wait = 0;
   onEnterFrame = doSpray;
}
function doSpray()
{
   addDrop();
}
function addDrop()
{
   drop = sprayer.attachMovie("Drop", "drop" + sprayer.getNextHighestDepth(), sprayer.getNextHighestDepth());
   drop._x = Math.random() * 5;
   drop._y = Math.random() * 4 - 2;
   drop._xscale = drop._yscale = 75;
   drop._rotation = Math.random() * 360;
   drop.vx = 5 + Math.random() * 15;
   drop.vy = Math.random() * drop.vx / 4 - drop.vx / 8;
   drop.onEnterFrame = moveDrop;
   wait++;
   if(wait > 90)
   {
      delete onEnterFrame;
      completeFunction();
   }
}
function moveDrop()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 15;
   this._alpha += -10;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
blowArrow._visible = false;
createEmptyMovieClip("sprayer", 1);
