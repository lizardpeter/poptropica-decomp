stop();
onEnterFrame = function()
{
   if(_parent.char._x < 1500 && _parent.char._y > 1520)
   {
      nextFrame();
   }
};
