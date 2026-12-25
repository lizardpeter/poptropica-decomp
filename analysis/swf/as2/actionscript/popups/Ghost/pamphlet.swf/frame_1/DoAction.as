stop();
_root.useArrow();
onEnterFrame = function()
{
   if(_framesloaded >= _totalframes)
   {
      nextFrame();
      delete onEnterFrame;
   }
};
