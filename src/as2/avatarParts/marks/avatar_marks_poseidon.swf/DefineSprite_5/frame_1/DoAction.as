function movePoint()
{
   this.t += tSpeed;
   this.radians = 0.2 * Math.sin(this.t);
   if(this.num != 0)
   {
      this._x = this.targ._x - r * Math.cos(this.targ.radians);
      this._y = this.targ._y - r * Math.sin(this.targ.radians);
      this.radians += this.targ.radians;
   }
}
r = 16;
mag = 30;
tSpeed = 0.1;
thickness = 16;
for(i = 0; i <= 5; i++)
{
   p = this["p" + i];
   p._visible = false;
   p.num = i;
   p.targ = this["p" + (i - 1)];
   p.t = tOffset - i * 1;
   if(i == 5)
   {
      p._visible = false;
   }
   p.onEnterFrame = movePoint;
   p.onEnterFrame();
}
onEnterFrame = function()
{
   clear();
   lineWidth = thickness;
   lineStyle(lineWidth, 0);
   moveTo(p0._x, p0._y);
   for(i = 0; i <= 4; i++)
   {
      lineWidth -= 1.5;
      lineStyle(lineWidth, 3951667);
      p = this["p" + i];
      n = this["p" + (i + 1)];
      mX = (p._x + n._x) / 2;
      mY = (p._y + n._y) / 2;
      curveTo(p._x, p._Y, mX, mY);
   }
};
onEnterFrame();
