startScale = _xscale;
onEnterFrame = function()
{
   dx = _parent.char._x - _X;
   dy = _parent.char._y - _Y;
   r = Math.sqrt(dx * dx + dy * dy);
   if(r < 200)
   {
      gScale = 20;
   }
   else
   {
      gScale = startScale;
   }
   _xscale = _yscale = _yscale + (gScale - _xscale) / 8;
};
