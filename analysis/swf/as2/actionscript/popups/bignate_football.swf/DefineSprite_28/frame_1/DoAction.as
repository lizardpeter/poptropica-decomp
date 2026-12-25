spineOffset = 29;
onEnterFrame = function()
{
   spine._x = (- spineOffset) * side._xscale / 100;
   spine._xscale = 100 - Math.abs(side._xscale);
};
