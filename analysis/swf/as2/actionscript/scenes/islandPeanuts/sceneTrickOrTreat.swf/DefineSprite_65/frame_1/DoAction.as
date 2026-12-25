btnStart.onRollOver = _root.useArrow;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnStart.onRelease = function()
{
   _visible = false;
   _parent.initGame();
};
