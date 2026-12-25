stop();
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnReset.onRollOver = _root.useArrow;
btnReset.onRelease = function()
{
   btnReset._y = 140;
   play();
};
btnReset._y = 133;
