speed = Math.random() * 4 + 4;
minScale = 30;
maxScale = Math.random() * 20 + 50;
this._xscale = this._yscale = minScale;
this._alpha = Math.random() * 50 + 50;
this.onEnterFrame = function()
{
   this._xscale = this._yscale += speed;
   if(this._xscale > maxScale)
   {
      speed *= -1;
   }
   else if(this._xscale < minScale)
   {
      speed = Math.random() * 4 + 4;
      maxScale = Math.random() * 20 + 50;
      this._alpha = Math.random() * 50 + 50;
   }
};
