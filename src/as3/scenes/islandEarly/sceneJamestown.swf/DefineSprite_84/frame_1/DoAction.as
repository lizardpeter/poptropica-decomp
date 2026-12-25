speed = Math.random() * 10 + 5;
maxScale = Math.random() * 50 + 50;
this._xscale = this._yscale = 0;
this._x = Math.random() * 20 - 10;
this._alpha = Math.random() * 50 + 50;
this.onEnterFrame = function()
{
   this._xscale = this._yscale += speed;
   if(this._xscale > maxScale)
   {
      speed *= -1;
   }
   else if(this._xscale < 0)
   {
      speed = Math.random() * 10 + 5;
      maxScale = Math.random() * 50 + 50;
      this._x = Math.random() * 20 - 10;
      this._alpha = Math.random() * 50 + 50;
   }
};
