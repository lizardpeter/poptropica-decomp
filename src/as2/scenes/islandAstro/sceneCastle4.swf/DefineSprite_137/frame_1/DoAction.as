id = "hit";
item = 118;
funcName = "itemHit";
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._rotation = 2 * Math.sin(t);
};
