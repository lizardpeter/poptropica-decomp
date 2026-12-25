beginSeason.onPress = function()
{
   _global.RealityTV.beginSeason();
};
beginSeason.onRollOver = _root.useArrow;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
