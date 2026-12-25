function startFlag()
{
   for(i = 1; i <= 4; i++)
   {
      pt = this["pt" + i];
      pt.startY = pt._y;
      pt.t = 0;
      if(i == 1 || i == 3 || i == 4)
      {
         pt.t = 1;
      }
      pt.onEnterFrame = function()
      {
         this.t += speed;
         this._y = this.startY + leftOffset + 20 * Math.sin(this.t);
      };
   }
   this.onEnterFrame = onEF;
}
function onEF()
{
   clear();
   lineStyle(1.5, 8601383);
   beginFill(12144451);
   moveTo(pt0._x, pt0._y);
   curveTo(pt1._x, pt1._y, pt2._x, pt2._y);
   curveTo(pt3._x, pt3._y, pt5._x, pt5._y);
   curveTo(pt4._x, pt4._y, pt0._x, pt0._y);
   if(Math.random() * 30 < 1)
   {
      speed = Math.random() * 0.1 + 0.1;
   }
   if(this._xscale != 100)
   {
      leftOffset = 20;
   }
}
speed = 0.1;
leftOffset = 0;
