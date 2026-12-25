stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
   }
};
