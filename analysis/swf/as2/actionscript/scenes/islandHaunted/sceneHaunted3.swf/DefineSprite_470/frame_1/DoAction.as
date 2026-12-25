maxD = 300;
onEnterFrame = function()
{
   dx = _parent.char._x - this._x;
   dy = _parent.char._y - this._y;
   d = Math.sqrt(dx * dx + dy * dy);
   if(d < maxD)
   {
      this._alpha = 100 * (maxD - d) / maxD;
      this._xscale = Math.random() * 20 + 80;
      this._yscale = Math.random() * 20 + 80;
   }
   else
   {
      this._alpha = 0;
   }
};
