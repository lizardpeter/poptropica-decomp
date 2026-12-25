t = 0;
onEnterFrame = function()
{
   t += 0.1;
   shine._rotation += 10;
   shine._alpha = 200 * Math.sin(t) - 150;
};
