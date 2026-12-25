stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      play();
      delete this.onEnterFrame;
   }
};
