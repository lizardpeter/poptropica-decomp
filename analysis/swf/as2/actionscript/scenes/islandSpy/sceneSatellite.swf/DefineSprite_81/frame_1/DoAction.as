function crash()
{
   if(lights._currentframe == 2)
   {
      _parent.destroyMachine();
      this.onEnterFrame = function()
      {
         this._rotation += (- this._rotation) / 8;
         this._y += 1;
         smoke = Smoke.duplicateMovieClip("smoke" + getNextHighestDepth(),getNextHighestDepth());
         smoke._alpha = Math.random() * 40 + 60;
         smoke._x = Math.random() * 400 - 200;
         smoke._y = Math.random() * 300;
         smoke._xscale = smoke._yscale = 0;
         smoke._rotation = Math.random() * 360;
         smoke.onEnterFrame = function()
         {
            if(this._alpha > 0)
            {
               this._alpha -= 5;
               this._xscale = this._yscale += 10;
            }
            else
            {
               this.removeMovieClip();
            }
         };
      };
   }
   lights.prevFrame();
   cracks.nextFrame();
   _root.showSound("crunch",this._x,this._y,4);
   i = 1;
   while(i <= 15)
   {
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
}
velX = 0;
velY = 0;
accelX = 0;
accelY = 0;
