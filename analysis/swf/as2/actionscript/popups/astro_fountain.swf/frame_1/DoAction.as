function closeGame()
{
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
}
stop();
_root.pointer.gotoAndStop("arrow");
_root.popupBack.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
_root.popupBack.btnClose.onRollOver = _root.useArrow;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
