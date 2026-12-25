avatar = _parent._parent._parent;
avatar.foot1._visible = false;
avatar.leg1._visible = false;
trace("leg avatar : " + avatar);
onEnterFrame = function()
{
   dx = avatar.foot1._x - avatar.leg1._x;
   dy = avatar.foot1._y - avatar.leg1._y;
   radians = Math.atan(dx / dy);
   _rotation = _rotation + (-180 * radians / 3.141592653589793 - _rotation) / 4;
};
