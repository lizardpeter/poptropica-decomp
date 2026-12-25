targetScale = 100;
this.onEnterFrame = function()
{
   if(Math.random() * 5 < 1)
   {
      targetScale = Math.random() * 20 + 90;
   }
   this._xscale = this._yscale += (targetScale - this._xscale) / 2;
};
