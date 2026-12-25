count = 0;
speed = -15;
wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 1)
   {
      wait = 0;
      count++;
      wind = attachMovie("Wind", "wind" + count, count);
      wind._x = Math.random() * spread - spread / 2;
      wind._alpha = Math.random() * 5 + 8;
      wind.onEnterFrame = function()
      {
         this._y += speed;
         this._alpha -= 1;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
};
