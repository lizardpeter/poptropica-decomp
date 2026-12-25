_root.useArrow();
btnClose.onRollOver = function()
{
   _root.pointer._visible = true;
   game.pointer._visible = false;
};
btnClose.onRollOut = function()
{
   _root.pointer._visible = false;
   game.pointer._visible = true;
};
btnClose.onRelease = function()
{
   _root.pointer._visible = true;
   _root.takeClick._visible = false;
   _root.unPauseGame();
   this._parent.removeMovieClip();
};
