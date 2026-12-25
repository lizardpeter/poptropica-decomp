stop();
onRollOver = _root.useArrow;
onPress = function()
{
   play();
};
if(_parent.facetBlue._currentframe == 1 && _parent.facetRed._currentframe == 1)
{
   delete _parent.showerDrops.onEnterFrame;
}
