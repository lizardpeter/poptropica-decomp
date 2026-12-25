function splash()
{
   i++;
   curSplash = this.attachMovie("Drip","splash" + i,i);
   curSplash._xscale = curSplash._yscale = Math.random() * 20 + 40;
   curSplash.velX = Math.random() * 10 - 5;
   curSplash.velY = (- Math.random()) * 8 - 2;
   curSplash.onEnterFrame = function()
   {
      this.velY += gravity;
      this._x += this.velX;
      this._y += this.velY;
      if(this._y >= 20)
      {
         this.removeMovieClip();
      }
   };
}
gravity = 1;
i = 0;
hitting = false;
this.onEnterFrame = function()
{
   if(Math.random() * 100 < 1)
   {
      i++;
      curDrip = this.attachMovie("Drip","drip" + i,i);
      curDrip._y = -682;
      curDrip.velY = 0;
      curDrip.onEnterFrame = function()
      {
         this.velY += gravity;
         this._y += this.velY;
         if(this._y >= 0)
         {
            this.removeMovieClip();
            j = 1;
            while(j <= 8)
            {
               splash();
               j++;
            }
         }
      };
   }
};
hit.onEnterFrame = function()
{
   if(this.hitTest(_parent.char.hit))
   {
      if(hitting == false)
      {
         k = 1;
         while(k <= 8)
         {
            splash();
            k++;
         }
      }
      hitting = true;
   }
   else
   {
      hitting = false;
   }
};
