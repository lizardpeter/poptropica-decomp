startY = this._y;
onEnterFrame = function()
{
   this._y = startY + Math.random() * 4 - 2;
};
