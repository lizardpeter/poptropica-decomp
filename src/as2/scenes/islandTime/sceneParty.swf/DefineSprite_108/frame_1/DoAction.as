gravity = 0.1;
maxVelY = 5;
onEnterFrame = function()
{
   if(Math.random() * 31 * 4 < 1)
   {
      bubble = _parent.bubble.duplicateMovieClip("bubble" + _parent.getNextHighestDepth(), _parent.getNextHighestDepth());
      bubble._x = this._x;
      bubble._y = this._y;
      bubble.velX = Math.random() * 4 - 2;
      bubble.velY = baseVelY + Math.random() * 4 - 2;
      bubble._xscale = bubble._yscale = Math.random() * 50 + 50;
      bubble.onEnterFrame = function()
      {
         this.velY += gravity;
         if(this.velY > maxVelY)
         {
            this.velY = maxVelY;
         }
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > _parent.baseGround || this._x < _parent.leftLimit || this._x > _parent.rightLimit)
         {
            this.removeMovieClip();
         }
      };
   }
};
