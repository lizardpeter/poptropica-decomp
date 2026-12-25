count = 0;
for(i = 1; i <= 12; i++)
{
   count++;
   curRock = rock.duplicateMovieClip("rock" + count, count);
   curRock._rotation = Math.random() * 360;
   curRock._xscale = curRock._yscale = Math.random() * 50 + 50;
   curRock._x = Math.random() * 70 - 35;
   curRock._y = Math.random() * 70 - 35;
   curRock.velX = curRock._x / 2;
   curRock.velY = (curRock._y - 40) / 2;
   curRock.onEnterFrame = function()
   {
      this.velY += 1.5;
      this._x += this.velX;
      this._y += this.velY;
      if(this._y > 400)
      {
         this.removeMovieClip();
      }
   };
}
