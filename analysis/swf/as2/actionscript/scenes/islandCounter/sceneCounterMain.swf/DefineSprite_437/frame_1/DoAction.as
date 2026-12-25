t = 0;
t2 = 0;
flapping = true;
by = this._y;
_xscale = _xscale * -1;
speed = 18;
onEnterFrame = function()
{
   if(flapping)
   {
      t += 0.5;
      if(t > 6.283185307179586)
      {
         t -= 6.283185307179586;
      }
   }
   else
   {
      t += (0.7 - t) / 4;
   }
   wing1._yscale = 100 * Math.sin(t);
   wing2._yscale = 100 * Math.sin(t);
   t2 += 0.03;
   this._y = by + 100 * Math.sin(t2);
   this._rotation = 10 * Math.cos(t2);
   if(Math.random() * 60 < 1)
   {
      flapping = !flapping;
   }
   this._x += speed;
   if(this._x > _parent.rightLimit + 400)
   {
      this._x = _parent.leftLimit - 400;
   }
};
