t = Math.random() * 6;
br = _rotation;
onEnterFrame = function()
{
   t += 0.1;
   this._rotation = br + 3 * Math.sin(t);
};
