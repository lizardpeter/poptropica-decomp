stop();
accelY = -0.5;
accelX = 0.1;
numPuffs = 0;
holding = false;
this.onEnterFrame = function()
{
   if(Math.random() > 0.5 && !holding)
   {
      dust = this.attachMovie("TorchFlame","dust" + this.getNextHighestDepth(),this.getNextHighestDepth());
      dust._x = Math.random() * 10 - 5;
      dust._y = Math.random() * 10 - 45;
      dust._xscale = dust._yscale = Math.random() * 50 + 30;
   }
   if(holding && numPuffs < 20)
   {
      numPuffs++;
   }
};
this.onPress = function()
{
   holding = true;
   numPuffs = 0;
   f = 1;
   while(f <= 5)
   {
      this["f" + f]._visible = false;
      f++;
   }
};
this.onRelease = function()
{
   holding = false;
   i = 1;
   while(i <= numPuffs)
   {
      puff = puffs.attachMovie("WhiteDot","puff" + puffs.getNextHighestDepth(),puffs.getNextHighestDepth());
      puff._x = Math.random() * 20 - 10;
      puff._y = Math.random() * 20 - 40;
      puff._xscale = puff._yscale = Math.random() * 100 + 300;
      puff._alpha = Math.random() * 25 + 25;
      puff.velY = Math.random() * 2 - 1;
      puff.velX = Math.random() * 2 - 1;
      puff.onEnterFrame = function()
      {
         if(this.velY > -5)
         {
            this.velY += accelY;
         }
         this.velX += accelX;
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 0.5;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
   f = 1;
   while(f <= 5)
   {
      this["f" + f]._visible = true;
      f++;
   }
};
this.onRollOver = _root.useArrow;
