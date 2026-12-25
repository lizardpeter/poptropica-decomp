function shower()
{
   dropCount++;
   drop = dropRef.duplicateMovieClip("drop" + dropCount, dropCount);
   drop._x = Math.random() * 20 - 10;
   drop._y = Math.random() * 18 - 9;
   drop._xscale = drop._yscale = Math.random() * 100 + 100;
   drop._rotation = Math.random() * 360;
   drop.velX = drop._x / 10;
   drop.velY = 0;
   drop.onEnterFrame = function()
   {
      this.velY += gravity;
      if(velY > 5)
      {
         velY = 5;
      }
      this._x += this.velX;
      this._y += this.velY;
      if(this._y > 200)
      {
         this.removeMovieClip();
      }
   };
}
gravity = 2;
dropCount = 0;
