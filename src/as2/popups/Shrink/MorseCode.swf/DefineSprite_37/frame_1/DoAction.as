head.by = head._y;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   head._y = head.by + 0.5 * Math.sin(t) + 0.5;
};
