Flame._visible = false;
fCount = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.3)
   {
      fCount++;
      f = Flame.duplicateMovieClip("f" + fCount, fCount);
      f._x += Math.random() * 20 - 10;
      f._xscale = f._yscale = 0;
      f.growing = true;
      f._alpha = Math.random() * 40 + 40;
      f.onEnterFrame = function()
      {
         if(this.growing)
         {
            this._y -= 0.5;
            this._xscale = this._yscale += 10;
            if(this._xscale > 95)
            {
               this.growing = false;
            }
         }
         else
         {
            this._y -= 2;
            this._alpha -= 10;
            if(this._alpha <= 0)
            {
               delete this.onEnterFrame;
               this.removeMovieClip();
            }
         }
      };
   }
};
