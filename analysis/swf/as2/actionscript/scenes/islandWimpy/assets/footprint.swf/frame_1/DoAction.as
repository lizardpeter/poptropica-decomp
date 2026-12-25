_alpha = 300;
onEnterFrame = function()
{
   this._alpha -= 6;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
};
