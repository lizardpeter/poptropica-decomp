radians = 0;
radius = 100;
baseX = -500;
baseY = -50;
bg.onEnterFrame = function()
{
   radians += 0.03;
   this._x = baseX + Math.round(radius * Math.cos(radians));
   this._y = baseY + Math.round(radius * Math.sin(radians)) / 2;
};
