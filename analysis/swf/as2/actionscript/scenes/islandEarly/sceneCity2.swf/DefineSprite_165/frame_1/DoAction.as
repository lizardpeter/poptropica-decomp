speed = -5;
startY = this._y;
i = 0;
halting = false;
wait = 0;
slowDown = 0;
waitMax;
this.onEnterFrame = function()
{
   if(halting)
   {
      wait++;
      if(wait > waitMax)
      {
         halting = false;
         wait = 0;
      }
   }
   else
   {
      this._x += speed;
      i += 0.7;
      this._y = startY + 2 * Math.sin(i);
   }
   if(this._x < 900)
   {
      speed = 5;
      this._xscale = -100;
   }
   if(this._x > 1870)
   {
      speed = -5;
      this._xscale = 100;
   }
   if(Math.random() * 30 < 1)
   {
      halting = true;
      waitMax = Math.random() * 30 + 30;
   }
};
