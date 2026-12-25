stop();
_root.takeClick._visible = false;
_root.pointer.gotoAndStop("click");
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
