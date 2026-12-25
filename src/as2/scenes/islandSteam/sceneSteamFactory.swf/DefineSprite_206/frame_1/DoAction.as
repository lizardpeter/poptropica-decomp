t = Math.random() * 6;
br = this._rotation;
onEnterFrame = function()
{
   t += 0.2;
   this._rotation = br + 6 * Math.sin(t);
   segment._rotation = 16 * Math.sin(t - 1);
   segment.segment._rotation = 24 * Math.sin(t - 2);
};
