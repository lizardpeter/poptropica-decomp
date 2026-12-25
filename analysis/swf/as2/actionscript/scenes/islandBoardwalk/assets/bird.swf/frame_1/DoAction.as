function chooseTarget()
{
   gx = scene.char._x - scene.bd._x + Math.random() * 600 - 300;
   gy = scene.char._y - scene.bd._y + Math.random() * 600 - 600;
}
scene = _root.camera.scene;
_X = scene.char._x * _root.bdScale;
_Y = scene.char._y - 300;
wing2._xscale *= -1;
vx = 0;
vy = 0;
ax = 0;
ay = 0;
maxA = 0.2;
t = 0;
damp = 0.9;
chooseTarget();
onEnterFrame = function()
{
   ax = (gx - _X) / 40;
   ay = (gy - _Y) / 40;
   if(ax > maxA)
   {
      ax = maxA;
   }
   else if(ax < - maxA)
   {
      ax = - maxA;
   }
   if(ay > maxA)
   {
      ay = maxA;
   }
   else if(ay < - maxA)
   {
      ay = - maxA;
   }
   vx += ax;
   vy += ay;
   vx *= damp;
   vy *= damp;
   _X = _X + vx;
   _Y = _Y + vy;
   _rotation = vx * 2;
   t += 0.2;
   wing1._rotation = 8 * vx * Math.sin(t);
   wing2._rotation = - wing1._rotation;
   if(Math.random() * 30 < 1)
   {
      chooseTarget();
   }
};
