function end()
{
   delete onEnterFrame;
   onEnterFrame = null;
}
function moveDrop()
{
   this._xscale = this._yscale += this.step;
   this.vy += this.ay;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y <= - h && !this.goingUp)
   {
      this.goingUp = true;
      this.step = -5;
      this.ay = 1;
      this.vx = this.dir * (Math.random() * 5 + 1);
      this.vy = 0;
      this._y = - h;
   }
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
w = shape._width;
h = shape._height;
dropCount = 0;
vx = 0;
vy = 0;
var WAIT = 2;
var waitCounter = 0;
var ending = false;
onEnterFrame = function()
{
   shape._height = this._y - hitClip._y - 20;
   h = shape._height;
   if(waitCounter == WAIT)
   {
      waitCounter = 0;
      dropCount++;
      drop = Drop.duplicateMovieClip("drop" + dropCount,dropCount);
      drop.dir = 2 * Math.round(Math.random()) - 1;
      drop._x = drop.dir * w / 2;
      drop._xscale = drop._yscale = Math.random() * 50 + 75;
      drop._rotation = Math.random() * 360;
      drop.vx = 0;
      drop.vy = -12;
      drop.ay = 0;
      drop.step = 0;
      drop.onEnterFrame = moveDrop;
   }
   waitCounter++;
};
