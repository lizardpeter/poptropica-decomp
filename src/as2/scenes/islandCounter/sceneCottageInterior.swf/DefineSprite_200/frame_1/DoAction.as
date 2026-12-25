t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._rotation = 7 * Math.sin(t);
};
