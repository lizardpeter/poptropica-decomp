t = 0;
br = _rotation;
onEnterFrame = function()
{
   t += 0.1;
   br = - _parent._rotation;
   _rotation = br + 8 * Math.sin(t);
};
