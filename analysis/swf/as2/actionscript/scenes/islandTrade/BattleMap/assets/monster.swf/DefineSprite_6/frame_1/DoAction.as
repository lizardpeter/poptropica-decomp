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
r = 10;
mag = 30;
tOffset = Math.random() * 6;
tSpeed = Math.random() * 0.04 + 0.06;
thickness = 14;
tLength = Math.random() * 6;
hit._alpha = 0;
i = 0;
while(i <= 5)
{
   p = this["p" + i];
   p.num = i;
   p.targ = this["p" + (i - 1)];
   p.t = tOffset - i * 1;
   p._visible = false;
   p.onEnterFrame = movePoint;
   p.onEnterFrame();
   i++;
}
onEnterFrame = function()
{
   clear();
   lineWidth = thickness;
   moveTo(p0._x,p0._y);
   i = 0;
   while(i <= 4)
   {
      lineWidth -= 1;
      if(i > 2)
      {
         lineStyle(lineWidth,_parent.lineColor);
      }
      else
      {
         lineStyle(lineWidth,_parent.underColor);
      }
      p = this["p" + i];
      n = this["p" + (i + 1)];
      mX = (p._x + n._x) / 2;
      mY = (p._y + n._y) / 2;
      curveTo(p._x,p._Y,mX,mY);
      i++;
   }
   lineWidth = thickness - 3;
   moveTo(p0._x,p0._y);
   i = 0;
   while(i <= 4)
   {
      lineWidth -= 1;
      if(i > 2)
      {
         lineStyle(lineWidth,_parent.skinColor);
      }
      else
      {
         lineStyle(lineWidth,_parent.underColor);
      }
      p = this["p" + i];
      n = this["p" + (i + 1)];
      mX = (p._x + n._x) / 2;
      mY = (p._y + n._y) / 2;
      curveTo(p._x,p._Y,mX,mY);
      i++;
   }
   hit._x = (p4._x + p5._x) / 2;
   hit._y = (p4._y + p5._y) / 2;
   if(canStretch)
   {
      tLength += 0.05;
      r = 20 + 10 * Math.sin(tLength);
   }
};
onEnterFrame();
