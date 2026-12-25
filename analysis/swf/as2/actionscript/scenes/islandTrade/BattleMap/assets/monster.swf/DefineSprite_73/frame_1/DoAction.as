_xscale = _yscale = 10;
t = 0;
expanding = false;
onEnterFrame = function()
{
   t += 0.1;
   this._rotation = 10 * Math.sin(t);
   if(expanding)
   {
      _xscale = _yscale = _yscale + (100 - _xscale) / 3;
      if(_xscale > 99)
      {
         expanding = false;
      }
   }
   else if(_xscale > 10)
   {
      _xscale = _yscale = _yscale - 1;
   }
   if(Math.random() * 120 < 1)
   {
      expanding = true;
   }
};
