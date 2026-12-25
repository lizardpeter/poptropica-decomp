function closeGame()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
btnClose.onRelease = function()
{
   closeGame();
};
btnClose.onRollOver = _root.useArrow;
bg.onRollOver = _root.useArrow;
