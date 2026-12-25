function splashToxin(posX, posY, num) /*: 4 3 2 1 */
{
   for(s = 1; s <= num; s++)
   {
      splashDepth++;
      splash = scene.toxinSplash.attachMovie("ToxinSplash", "toxinSplash" + splashDepth, splashDepth);
      splash._x = posX;
      splash._y = posY;
      splash._xscale = splash._yscale = Math.random() * 50 + 75;
      splash._rotation = Math.random() * 360;
      splash.vx = Math.random() * 40 - 20;
      splash.vy = Math.random() * 30 - 30;
      splash.onEnterFrame = moveSplash;
   }
}
function moveSplash()
{
   this.vy += scene.gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 5;
   if(this._xscale <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
stop();
scene = _parent._parent._parent._parent;
delete onEnterFrame;
this._rotation = 0;
splashDepth = 0;
