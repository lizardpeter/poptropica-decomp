function init()
{
   char = _parent.char;
   onEnterFrame = fly;
}
function fly()
{
   t += 0.7;
   wing1._rotation = 40 * Math.sin(t);
   wing2._rotation = - wing1._rotation;
   if(char._y < 380)
   {
      offset = 150;
   }
   else if(Math.random() * 10 < 1)
   {
      offset = 300 - Math.random() * 30;
   }
   ty = char._y - offset;
   dx = tx - _X;
   dy = ty - _Y;
   if(Math.abs(dx) < 10)
   {
      tx = Math.random() * 2400;
   }
   if(dx > 0)
   {
      ax = 1;
      _xscale = 100;
   }
   else
   {
      ax = -1;
      _xscale = -100;
   }
   ay = dy / 20;
   vx += ax;
   vy += ay;
   vx *= damp;
   vy *= damp;
   _X = _X + vx;
   _Y = _Y + vy;
   _rotation = vx;
   _parent.item1._x = _X;
   _parent.item1._y = _Y + 20;
   _parent.item1._rotation = vx * 1.5;
}
wing2._xscale = -100;
t = 0;
vx = 0;
vy = 0;
damp = 0.92;
tx = _X;
ty = _Y;
offset = 300;
onEnterFrame = function()
{
   if(_parent.char._x < 420 && _parent.char._y > 830)
   {
      init();
   }
};
