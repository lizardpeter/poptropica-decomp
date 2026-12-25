stop();
this.onEnterFrame = function()
{
   if(this._framesloaded > 0)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
_root.popupBack.btnClose.onRollOver = _root.useArrow;
