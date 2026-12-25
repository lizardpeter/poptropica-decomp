t = 0;
onEnterFrame = function()
{
   t += 0.1;
   _rotation = 5 + 5 * Math.sin(t);
};
