count = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.5)
   {
      count++;
      foam = Foam.duplicateMovieClip("foam" + count, count);
      foam._x = Math.random() * span - span / 2;
      foam._y = Math.random() * 4 - 2;
      foam._alpha = 50;
      foam._rotation = Math.random() * 360;
      foam._xscale = foam._yscale = 0;
      foam.onEnterFrame = function()
      {
         if(this._alpha > 0)
         {
            this._xscale = this._yscale += 20;
            this._alpha -= 0.5;
         }
         else
         {
            this.removeMovieClip();
         }
      };
   }
};
