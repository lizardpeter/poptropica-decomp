i = 1;
while(i <= 15)
{
   shard = Shard.duplicateMovieClip("shard" + i,getNextHighestDepth());
   shard._alpha = 100;
   shard._x = Math.random() * 60 - 30;
   shard._y = Math.random() * 60 - 30;
   shard._xscale = shard._yscale = Math.random() * 50 + 50;
   shard.turn = Math.random() * 20 - 10;
   shard.velX = shard._x;
   shard.velY = shard._y;
   shard.onEnterFrame = function()
   {
      this._x += this.velX;
      this._y += this.velY;
      this._rotation += this.turn;
      if(this._xscale > 0)
      {
         this._xscale = this._yscale -= 5;
      }
      else
      {
         this.removeMovieClip();
      }
   };
   smoke = Smoke.duplicateMovieClip("smoke" + i,getNextHighestDepth());
   smoke._alpha = Math.random() * 20 + 50;
   smoke._x = Math.random() * 60 - 30;
   smoke._y = Math.random() * 60 - 30;
   smoke._xscale = smoke._yscale = Math.random() * 50 + 100;
   smoke.velX = smoke._x;
   smoke.velY = smoke._y;
   smoke.onEnterFrame = function()
   {
      this.velX *= 0.8;
      this.velY *= 0.8;
      this._x += this.velX;
      this._y += this.velY;
      if(this._xscale > 0)
      {
         this._xscale = this._yscale -= 5;
      }
      else
      {
         this.removeMovieClip();
      }
   };
   i++;
}
