speed = 0.1;
mag = 3;
for(i = 1; i <= 9; i++)
{
   t = this["t" + i];
   t.time = i;
   t.id = i;
   t._xscale = (i - 1) * 12 + 100;
   t.onEnterFrame = function()
   {
      this.time += speed;
      this._x = mag * this.id * Math.sin(this.time);
   };
}
