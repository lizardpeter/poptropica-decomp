targetY = liquid._y;
onEnterFrame = function()
{
   if(targetY < liquid._y)
   {
      liquid._y -= 0.5;
      bubbles.limit = liquid._y;
   }
   if(_parent.smoking)
   {
      smoke = attachMovie("Smoke", "smoke" + getNextHighestDepth(), getNextHighestDepth());
      smoke._x = Math.random() * 10 - 5;
      smoke._y = liquid._y;
      smoke._xscale = smoke._yscale = Math.random() * 50 + 50;
      smoke._rotation = Math.random() * 360;
      liquidColor = _parent.drinkCT.rgb;
      setColor = new Color(smoke);
      setColor.setRGB(liquidColor);
      smoke._alpha = 0;
      smoke.velY = 0;
      smoke.alphaValue = 0;
      smoke.onEnterFrame = function()
      {
         this.velY += -0.1;
         this._y += this.velY;
         if(this.alphaValue < 50)
         {
            this.alphaValue += 0.2;
            this._alpha = this.alphaValue;
         }
         if(this._y < -400)
         {
            this.removeMovieClip();
         }
      };
   }
};
