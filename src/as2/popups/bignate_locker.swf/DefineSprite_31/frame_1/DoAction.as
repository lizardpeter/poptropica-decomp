stop();
onRollOver = _root.useArrow;
onRelease = function()
{
   if(_currentframe == 2 && !_parent.winning)
   {
      play();
   }
};
digits = [7, 8, 9, 0, 1, 2];
nextFrame();
