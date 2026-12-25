strings.onEnterFrame = function()
{
   this.clear();
   this.lineStyle(1, 16777215);
   this.moveTo(0, 0);
   this.lineTo(balloon._x, balloon._y);
};
i = Math.random() * 2;
step = Math.random() * 0.1 + 0.05;
balloon.onEnterFrame = function()
{
   i += step;
   this._x = 2 * Math.sin(i);
};
