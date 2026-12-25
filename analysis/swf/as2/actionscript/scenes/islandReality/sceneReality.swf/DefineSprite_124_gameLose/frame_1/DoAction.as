returnHome.onPress = function()
{
   _global.RealityTV.exitScene();
};
returnHome.onRollOver = _root.useArrow;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
