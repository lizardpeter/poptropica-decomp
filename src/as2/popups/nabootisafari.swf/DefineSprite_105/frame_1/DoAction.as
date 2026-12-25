t = 0;
onEnterFrame = function()
{
   t += 0.5;
   this._yscale = 100 * Math.cos(t);
   if(this._yscale > 0 && this._yscale < 50)
   {
      this._yscale = 50;
   }
   else if(this._yscale < 0 && this._yscale > -50)
   {
      this._yscale = -50;
   }
};
