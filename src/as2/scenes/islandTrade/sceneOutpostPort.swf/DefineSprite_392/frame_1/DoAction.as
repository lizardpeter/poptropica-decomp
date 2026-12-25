t = 0;
v = 0;
tv = 0.1;
onEnterFrame = function()
{
   v += (tv - v) / 4;
   t += v;
   this._xscale = 90 + 10 * Math.sin(t);
   if(Math.random() * 30 < 1)
   {
      tv = Math.random() * 0.1 + 0.1;
   }
};
