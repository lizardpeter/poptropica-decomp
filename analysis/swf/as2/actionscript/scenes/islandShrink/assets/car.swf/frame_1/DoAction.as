stop();
onEnterFrame = function()
{
   if(_framesloaded >= _totalframes && _parent.char.loadingFinished)
   {
      delete onEnterFrame;
      nextFrame();
   }
};
