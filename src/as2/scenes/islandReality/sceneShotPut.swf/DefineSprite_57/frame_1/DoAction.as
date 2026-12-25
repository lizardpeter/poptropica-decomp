stop();
t = 0;
onEnterFrame = function()
{
   t += 0.2;
   pointer._rotation = 135 + 40 * Math.sin(t);
};
