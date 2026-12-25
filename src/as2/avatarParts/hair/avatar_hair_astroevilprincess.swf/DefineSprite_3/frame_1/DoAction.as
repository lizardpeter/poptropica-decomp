speed = 0.2;
char = _parent._parent._parent;
for(i = 1; i <= 5; i++)
{
   pt = this["pt" + i];
   pt.startY = pt._y;
   pt.t = 0;
   if(i == 1 || i == 5)
   {
      pt.t = 1;
   }
   pt.onEnterFrame = function()
   {
      this.t += speed;
      this._y = this.startY + 35 * Math.sin(this.t);
   };
}
onEnterFrame = function()
{
   clear();
   lineStyle(2, 16777215, 80);
   beginFill(16777215, 40);
   moveTo(pt0._x, pt0._y);
   curveTo(pt1._x, pt1._y, pt2._x, pt2._y);
   lineTo(pt3._x, pt3._y);
   lineTo(pt4._x, pt4._y);
   curveTo(pt5._x, pt5._y, pt6._x, pt6._y);
   lineTo(pt0._x, pt0._y);
   this._rotation = 50 - 2 * Math.abs(char.speed);
};
