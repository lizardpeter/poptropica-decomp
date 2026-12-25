id = "hit";
item = 123;
funcName = "itemHit";
t = 0;
onEnterFrame = function()
{
   shine._rotation += 5;
   t += 0.1;
   shine._alpha = shine._xscale = shine._yscale = 100 * Math.sin(t);
};
