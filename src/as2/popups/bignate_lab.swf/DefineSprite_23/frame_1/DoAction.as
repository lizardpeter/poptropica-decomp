function addWave()
{
   wave = attachMovie("WaveBubble", "wave" + getNextHighestDepth(), getNextHighestDepth());
   neg *= -1;
   wave.velX = 6 * neg;
   wave.onEnterFrame = function()
   {
      this._x += this.velX;
      this._y += 0.1;
      if(this._y > 3)
      {
         this.removeMovieClip();
      }
   };
}
neg = 1;
