t = Math.random() * 6;
onEnterFrame = function()
{
   t += _parent.speed;
   this._rotation = 10 * Math.sin(t);
};
