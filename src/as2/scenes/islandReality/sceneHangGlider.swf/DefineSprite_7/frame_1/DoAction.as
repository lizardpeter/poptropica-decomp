t = 0;
onEnterFrame = function()
{
   speed = Math.sqrt(_parent.vx * _parent.vx);
   t += speed / 50;
   _rotation = 0 - 20 * Math.sin(t);
};
