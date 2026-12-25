function movePoint()
{
   this.t += tSpeed;
   this.radians = 0.5 * Math.sin(this.t);
   if(this.num != 0)
   {
      this._x = this.targ._x - r * Math.cos(this.targ.radians);
      this._y = this.targ._y - r * Math.sin(this.targ.radians);
      this.radians += this.targ.radians;
   }
}
r = Math.random() * 10 + 15;
mag = 30;
tOffset = Math.random() * 3;
head._rotation = - this._rotation;
tSpeed = Math.random() * 0.05 + 0.08;
thickness = Math.round(Math.random() * 6) + 24;
i = 0;
while(i <= 5)
{
   p = this["p" + i];
   p.num = i;
   p.targ = this["p" + (i - 1)];
   p.t = tOffset - i * 1;
   if(i == 5)
   {
      p._visible = false;
   }
   p.onEnterFrame = movePoint;
   p.onEnterFrame();
   i++;
}
onEnterFrame = function()
{
   clear();
   lineWidth = thickness;
   lineStyle(lineWidth,3951667);
   moveTo(p0._x,p0._y);
   i = 0;
   while(i <= 4)
   {
      lineWidth -= 1;
      lineStyle(lineWidth,3951667);
      p = this["p" + i];
      n = this["p" + (i + 1)];
      mX = (p._x + n._x) / 2;
      mY = (p._y + n._y) / 2;
      curveTo(p._x,p._Y,mX,mY);
      i++;
   }
   lineWidth = thickness - 5;
   lineStyle(lineWidth,7968614);
   moveTo(p0._x,p0._y);
   i = 0;
   while(i <= 4)
   {
      lineWidth -= 1;
      lineStyle(lineWidth,7968614);
      p = this["p" + i];
      n = this["p" + (i + 1)];
      mX = (p._x + n._x) / 2;
      mY = (p._y + n._y) / 2;
      curveTo(p._x,p._Y,mX,mY);
      i++;
   }
   head._x = (p4._x + p5._x) / 2;
   head._y = (p4._y + p5._y) / 2;
   if(Math.random() * 30 < 1)
   {
      head.showTongue();
   }
};
onEnterFrame();
