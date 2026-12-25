count = 0;
onEnterFrame = function()
{
   if(Math.random() * 40 < 1)
   {
      count++;
      drop = Drop.duplicateMovieClip("drop" + count, count);
      drop.vy = 0;
      drop.onEnterFrame = function()
      {
         this.vy += 0.5;
         this._y += this.vy;
         if(this._y > 100)
         {
            this.removeMovieClip();
         }
      };
   }
};
