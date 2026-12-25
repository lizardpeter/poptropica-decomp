t = Math.random() * 6;
br = _rotation;
onEnterFrame = function()
{
   t += 0.05;
   _rotation = br + 10 * Math.sin(t);
};
