t = 0;
t2 = 0;
speed = 20;
base = 80;
onEnterFrame = function()
{
   t2 += 0.02;
   _yscale = _xscale + 1 * Math.sin(t);
   speed = 15 + 15 * Math.sin(t2);
   t += speed / 50;
   wing1._yscale = wing2._yscale = base + speed * Math.sin(t);
};
