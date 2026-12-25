count = 0;
onEnterFrame = function()
{
   if(!_parent.fountainOff)
   {
      count++;
      bubble = Bubble.duplicateMovieClip("bubble" + count, count);
      bubble._x = Math.random() * 100 - 50;
      bubble._xscale = bubble._yscale = 0;
      bubble._alpha = 100;
      bubble.onEnterFrame = function()
      {
         this._xscale = this._yscale += 10;
         this._alpha -= 5;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
};
