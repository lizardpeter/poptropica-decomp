vr = 0;
gr = 0;
onEnterFrame = function()
{
   ar = (gr - _rotation) / 20;
   vr += ar;
   vr *= 0.9;
   _rotation = _rotation + vr;
};
