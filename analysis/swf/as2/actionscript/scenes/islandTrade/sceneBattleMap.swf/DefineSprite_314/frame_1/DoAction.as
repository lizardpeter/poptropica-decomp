_alpha = 0;
onEnterFrame = function()
{
   if(_alpha > 0)
   {
      _alpha = _alpha - 10;
   }
   if(Math.random() * 60 < 1)
   {
      _alpha = 100;
      _xscale = _yscale = Math.random() * 50 + 75;
   }
};
