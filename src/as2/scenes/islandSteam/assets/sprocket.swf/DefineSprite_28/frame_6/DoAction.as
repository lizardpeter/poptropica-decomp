hologram._xscale = hologram._yscale = 0;
hologram.onEnterFrame = function()
{
   this._xscale = this._yscale += 10;
   if(this._xscale >= 100)
   {
      delete this.onEnterFrame;
      this._xscale = this._yscale = 100;
   }
};
