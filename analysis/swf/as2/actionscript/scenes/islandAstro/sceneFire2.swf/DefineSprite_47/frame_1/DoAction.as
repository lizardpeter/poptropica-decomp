this.swapDepths(50000);
onEnterFrame = function()
{
   if(_parent.blowing)
   {
      this._xscale += (150 - this._xscale) / 4;
      this._yscale += (80 - this._yscale) / 4;
      _parent.heat._alpha += (100 - _parent.heat._alpha) / 8;
   }
   else
   {
      this._xscale += (100 - this._xscale) / 4;
      this._yscale += (100 - this._yscale) / 4;
      _parent.heat._alpha += (- _parent.heat._alpha) / 8;
   }
};
