speed = 0.1;
mag = 3;
i = 1;
while(i <= 9)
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
   i++;
}
