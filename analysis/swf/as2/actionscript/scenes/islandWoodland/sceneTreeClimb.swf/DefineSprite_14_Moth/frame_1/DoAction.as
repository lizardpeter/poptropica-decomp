function moveMoth()
{
   r += vr;
   radians = 3.141592653589793 * r / 180;
   vx = v * Math.cos(radians);
   vy = v * Math.sin(radians);
   _X = _X + vx;
   _Y = _Y + vy;
   _rotation = r;
   if(Math.random() * 30 < 1)
   {
      vr *= -1;
   }
   t += v / 8;
   wing1._xscale = 40 * Math.sin(t) + 60;
   wing2._xscale = - wing1._xscale;
}
r = _rotation;
vr = 10 * (2 * Math.round(Math.random()) - 1);
v = Math.random() * 4 + 6;
vx = 0;
vy = 0;
t = 0;
_xscale = _yscale = Math.random() * 40 + 60;
wing2._xscale *= -1;
char = _parent.char;
onEnterFrame = function()
{
   dx = char._x - _X;
   dy = char._y - _Y;
   if(Math.abs(dx) < 100 && Math.abs(dy) < 100)
   {
      onEnterFrame = moveMoth;
   }
};
