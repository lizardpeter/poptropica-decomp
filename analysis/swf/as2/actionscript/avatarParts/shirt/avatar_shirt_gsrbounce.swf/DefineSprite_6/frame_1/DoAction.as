offsetY = _Y - 0.36 * _parent._parent._y;
offsetX = _X;
onEnterFrame = function()
{
   _Y = -0.36 * _parent._parent._y + offsetY;
};
