function wobble()
{
   this.t += Math.abs(speed) / 10;
   this._rotation = this.mag * Math.cos(this.t);
   this._y = this.by + 2 * Math.sin(this.t);
}
speed = 0;
accel = 0;
tX = this._x;
damp = 0.75;
huh._visible = false;
i = 1;
while(i <= 4)
{
   l = this["l" + i];
   l.t = i;
   l.bx = l._x;
   l.by = l._y;
   l.mag = 20;
   l.onEnterFrame = wobble;
   i++;
}
head.t = 0;
head.by = head._y;
head.mag = 5;
head.onEnterFrame = wobble;
tail.t = -2;
tail.by = tail._y;
tail.mag = 5;
tail.onEnterFrame = wobble;
onEnterFrame = function()
{
   if(tX < this._x - 30)
   {
      accel = -6;
   }
   else if(tX > this._x + 30)
   {
      accel = 6;
   }
   else
   {
      accel = 0;
   }
   speed += accel;
   speed *= damp;
   this._x += speed;
   if(speed < 0)
   {
      this._xscale = 100;
   }
   else
   {
      this._xscale = -100;
   }
};
