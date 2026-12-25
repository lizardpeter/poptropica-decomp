stop();
noBtn.onRelease = function()
{
   this._parent.swapDepths(this._parent.getInstanceAtDepth(this._parent.getNextHighestDepth() - 1));
   gotoAndStop(1);
};
yesBtn.onRelease = function()
{
   _global.RealityTV.exitScene();
};
noBtn.onRollOver = yesBtn.onRollOver = _root.useArrow;
invisBtn.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
