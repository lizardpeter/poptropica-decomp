stop();
hit.onRollOver = _root.useArrow;
hit.onRelease = function()
{
   _parent.char.clickClipTarget(this._parent);
};
targetFunction = function()
{
   play();
   btnPlay.gotoAndStop(1);
};
