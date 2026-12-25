startScale = _xscale;
onEnterFrame = function()
{
   dx = _parent.char._x - _x;
   dy = _parent.char._y - _y;
   r = Math.sqrt(dx * dx + dy * dy);
   if(r < 200)
   {
      gScale = 20;
   }
   else
   {
      gScale = startScale;
   }
   _xscale = _yscale += (gScale - _xscale) / 8;
};
