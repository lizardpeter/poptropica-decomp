id = "hit";
item = 101;
funcName = "itemHit";
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._rotation = 10 * Math.sin(t);
};
