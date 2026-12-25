stop();
btnClose.onRollOver = btnTryAgain.onRollOver = _root.useArrow;
btnClose.onRelease = function()
{
   _parent.closeGame();
};
btnTryAgain.onRelease = function()
{
   _parent.play();
};
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
