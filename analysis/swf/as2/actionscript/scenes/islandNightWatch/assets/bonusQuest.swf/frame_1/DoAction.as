stop();
onEnterFrame = function()
{
   if(_root._currentframe > 11)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
};
