count = 0;
speed = -15;
haspower = false;
onEnterFrame = function()
{
   if(haspower == true)
   {
      count++;
      wind = attachMovie("Wind","wind" + count,count);
      wind._x = Math.random() * spread - spread / 2;
      wind._xscale = wind._yscale = 10;
      wind._alpha = Math.random() * 20 + 30;
      wind.onEnterFrame = function()
      {
         rand = random(2);
         if(this._x < (- spread) / 4 && this._x > (- maxspread) / 3 && rand == 1)
         {
            this._x -= 5;
         }
         else if(this._x > spread / 4 && this._x < maxspread / 3 && rand == 1)
         {
            this._x += 5;
         }
         this._xscale = this._yscale = this._xscale + 20;
         this._y += speed;
         this._alpha -= 2;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
};
