_alpha = 0;
onRollOver = function()
{
   _root.pointer.gotoAndStop("magnify");
};
onRelease = function()
{
   _parent.zoomArea = this;
   _root.popup("Wimpy/zoomIn.swf", true, true);
};
