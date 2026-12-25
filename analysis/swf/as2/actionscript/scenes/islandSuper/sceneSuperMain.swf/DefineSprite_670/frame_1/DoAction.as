alphaChange = -5;
onEnterFrame = function()
{
   this._alpha += alphaChange;
   if(this._alpha < 0 || this._alpha > 100)
   {
      alphaChange *= -1;
   }
};
