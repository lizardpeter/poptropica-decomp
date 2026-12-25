if(Math.random() < 0.5)
{
   _yscale = _yscale * -1;
}
br = _rotation;
t = Math.random() * 6;
onEnterFrame = function()
{
   t += 0.5;
   _rotation = br + 20 * Math.sin(t);
};
