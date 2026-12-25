function init()
{
   shape._yscale = 0;
   _visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait < 30)
      {
         if(shape._yscale < 100)
         {
            shape._yscale += 10;
         }
         makeDrop();
      }
      else if(wait < 60)
      {
         if(shape._yscale > 0)
         {
            shape._yscale -= 10;
         }
      }
      else
      {
         delete this.onEnterFrame;
         _visible = false;
      }
      h = shape._height;
   };
}
function makeDrop()
{
   dropCount++;
   drop = Drop.duplicateMovieClip("drop" + dropCount,dropCount);
   drop.dir = 2 * Math.round(Math.random()) - 1;
   drop._x = drop.dir * w / 2;
   drop._xscale = drop._yscale = Math.random() * 50 + 75;
   drop._rotation = Math.random() * 360;
   drop.vx = 0;
   drop.vy = -20;
   drop.ay = 0;
   drop.step = 0;
   drop.onEnterFrame = moveDrop;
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
w = shape._width - 10;
h = shape._height;
dropCount = 0;
_visible = false;
Drop._visible = false;
