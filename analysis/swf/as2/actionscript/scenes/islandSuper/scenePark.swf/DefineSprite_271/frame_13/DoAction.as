i = 1;
while(i <= 8)
{
   dirt = Dirt.duplicateMovieClip("dirt" + i,i);
   dirt._alpha = 100;
   dirt._xscale = dirt._yscale = Math.random() * 50 + 100;
   dirt._x = Math.random() * 40 - 20;
   dirt.velX = Math.random() * 10 - 5;
   dirt.velY = Math.random() * 10 - 15;
   dirt.onEnterFrame = function()
   {
      this.velY += 1;
      this._x += this.velX;
      this._y += this.velY;
      if(this._y > 0)
      {
         this.removeMovieClip();
      }
   };
   i++;
}
