stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
