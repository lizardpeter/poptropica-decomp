game._visible = true;
btnClose.onRollOver = _root.useArrow;
btnClose.onPress = function()
{
   _root.unPauseGame();
   this._parent.removeMovieClip();
};
