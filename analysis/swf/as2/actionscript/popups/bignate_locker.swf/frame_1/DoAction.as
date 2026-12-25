function closeGame()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
btnClose.onRelease = function()
{
   closeGame();
};
btnClose.onRollOver = _root.useArrow;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
