function StickSyringe()
{
   syringe._visible = true;
}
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
   if(this._x > char._x)
   {
      _xscale = -100;
   }
   else
   {
      _xscale = 100;
   }
   if(panick == true)
   {
      this._rotation = random(30) - 15;
   }
}
wing2._xscale = -100;
t = 0;
vx = 0;
vy = 0;
damp = 0.92;
tx = _X;
ty = _Y;
offset = 300;
panick = false;
syringe._visible = false;
