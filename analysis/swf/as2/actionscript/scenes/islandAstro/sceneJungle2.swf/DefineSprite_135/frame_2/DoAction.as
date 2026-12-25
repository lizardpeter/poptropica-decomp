count = 0;
i = 1;
while(i <= 20)
{
   count++;
   s = Smoke.duplicateMovieClip("s" + count,count);
   s._x = Math.random() * 100 - 50;
   s._y = Math.random() * 100 - 50;
   s.vx = s._x / 4;
   s.vy = s._y / 4;
   s._rotation = Math.random() * 360;
   s._xscale = s._yscale = Math.random() * 50 + 75;
   s.onEnterFrame = function()
   {
      this.vx *= 0.9;
      this.vy *= 0.9;
      this._x += this.vx;
      this._y += this.vy;
      this._xscale = this._yscale -= 5;
      if(this._xscale <= 0)
      {
         this.removeMovieClip();
      }
   };
   i++;
}
Smoke._visible = false;
