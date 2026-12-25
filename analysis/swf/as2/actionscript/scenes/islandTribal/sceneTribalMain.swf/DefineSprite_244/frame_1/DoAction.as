stop();
onRollOver = _root.useArrow;
onRelease = function()
{
   if(_currentframe == 1 || _currentframe == 2)
   {
      gotoAndStop("press");
   }
};
