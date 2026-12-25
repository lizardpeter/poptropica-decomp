stop();
_root.useArrow();
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete onEnterFrame;
      nextFrame();
   }
};
