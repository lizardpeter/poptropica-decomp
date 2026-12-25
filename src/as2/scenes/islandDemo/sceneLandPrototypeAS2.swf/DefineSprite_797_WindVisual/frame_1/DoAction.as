count = 0;
speed = -15;
exportName = "WindVisual";
spread = this._width;
onEnterFrame = function()
{
   count++;
   wind = attachMovie("Wind", "wind" + count, count);
   wind._x = Math.random() * spread - spread / 2;
   wind._alpha = Math.random() * 20 + 30;
   wind.onEnterFrame = function()
   {
      this._y += speed;
      this._alpha -= 4;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
