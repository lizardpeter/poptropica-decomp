stop();
_root.pointer.gotoAndStop("arrow");
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
_root.popupBack.btnClose.onRollOver = _root.useArrow;
_root.popupBack.btnClose.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
