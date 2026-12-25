stop();
iWing = 1.5707963267948966;
iJaw = 0;
startY = this._y;
t = 0;
onEnterFrame = function()
{
   iWing += 0.5;
   iJaw += 0.3;
   wing._yscale = 100 * Math.cos(iWing);
   jaw._rotation = 30 * Math.sin(iJaw) - 30;
   t += 0.1;
   this._y = startY + 40 * Math.sin(t);
};
