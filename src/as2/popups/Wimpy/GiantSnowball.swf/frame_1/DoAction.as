stop();
_root.pointer.gotoAndStop("click");
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      play();
      delete this.onEnterFrame;
   }
};
