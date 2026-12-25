offsetY = _y - 0.36 * _parent._parent._y;
offsetX = _x;
onEnterFrame = function()
{
   _y = -0.36 * _parent._parent._y + offsetY;
};
