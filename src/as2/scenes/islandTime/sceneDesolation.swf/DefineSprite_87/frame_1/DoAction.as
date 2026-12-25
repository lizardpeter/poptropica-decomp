smokeX = Math.random() * (_parent.rightLimit - 200) + 100;
accelX = 0.02;
accelY = -0.03;
smokeCount = 0;
smokeRef.onEnterFrame = function()
{
   if(Math.random() < 0.5)
   {
      smokeCount++;
      smoke = smokeRef.duplicateMovieClip("smoke" + smokeCount, smokeCount);
      smoke._x = smokeX;
      smoke._xscale = smoke._yscale = Math.random() * 20 + 10;
      smoke._rotation = Math.random() * 360;
      smoke.velX = Math.random() * 0.2 - 0.1;
      smoke.velY = Math.random() * 0.2 - 0.1;
      smoke.onEnterFrame = function()
      {
         if(this.velY > -2)
         {
            this.velY += accelY;
         }
         else
         {
            this.velX += accelX;
         }
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale += 1;
         if(this._x > _parent.rightLimit + 20 || this._y < -510)
         {
            this.removeMovieClip();
         }
      };
   }
};
