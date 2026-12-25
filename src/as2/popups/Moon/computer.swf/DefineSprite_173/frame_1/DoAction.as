exitBTN.onRelease = function()
{
   _parent.gotoAndStop("menu");
};
stop();
trace("cmdText = " + _parent._parent.cmdText);
gotoAndStop(_parent._parent.cmdText);
