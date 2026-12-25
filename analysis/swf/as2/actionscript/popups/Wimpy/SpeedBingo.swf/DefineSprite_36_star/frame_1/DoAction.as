this._xscale = this._yscale = 50;
this._rotation = Math.random() * 180 - 180;
onEnterFrame = function()
{
   this._alpha -= 5;
   this._xscale += 5;
   this._yscale += 5;
   if(this._alpha == 0)
   {
      removeMovieClip(this);
      false;
      this = null;
   }
};
